#!/usr/bin/env ruby
# Evaluates downturn trigger thresholds against live market data.
# Sends macOS notifications when thresholds are breached.
# Designed to run hourly via launchd.
#
# Usage: (set -a; source .env; set +a; bundle exec ruby src/triggers/check_triggers.rb)

require 'net/http'
require 'net/https'
require 'json'
require 'uri'
require 'time'

# Load .env without dotenv gem — parse key=value lines, skip comments/blanks
env_file = File.expand_path('../../.env', __dir__)
if File.exist?(env_file)
  File.readlines(env_file).each do |line|
    line = line.strip
    next if line.empty? || line.start_with?('#')
    key, value = line.split('=', 2)
    ENV[key.strip] ||= value&.strip&.delete_prefix('"')&.delete_suffix('"') if key
  end
end

REPORT_GLOB  = File.join(__dir__, '../../report/*-DownturnEvaluation.md')
STATE_FILE   = File.expand_path('../../state/trigger_state.json', __dir__)
FRED_API_KEY = ENV['FRED_API_KEY']

FRED_CACHE_TTL   = 6 * 3600   # 6 hours — FRED data is daily at most
CAPE_CACHE_TTL   = 24 * 3600  # 24 hours — CAPE changes monthly
PRICE_CACHE_TTL  = 4 * 3600   # 4 hours — equity prices (covers after-hours gap)
NOTIFY_COOLDOWN  = 6 * 3600   # 6 hours between repeat notifications per indicator

# ---------------------------------------------------------------------------
# Hardcoded trigger thresholds (overridden by parse_thresholds if report found)
# ---------------------------------------------------------------------------
DEFAULTS = {
  'VIX'        => { threshold: 25.0,   op: :gte, sustained_days: 3, meaning: 'Correction underway' },
  'SAHM'       => { threshold: 0.50,   op: :gte,                    meaning: 'Recession started' },
  'SP500'      => { threshold: nil,    op: :below_200ma,            meaning: 'Technical breakdown' },
  'UNEMP'      => { threshold: 4.8,    op: :gte,                    meaning: 'Approaching Sahm trigger' },
  'CPI'        => { threshold: 5.0,    op: :gte,                    meaning: 'Fed forced to hike' },
  'TNX'        => { threshold: 5.5,    op: :gte,                    meaning: 'Rate shock to valuations' },
  'CAPE'       => { threshold: 45.0,   op: :gte,                    meaning: 'Dot-com bubble extreme' },
  'VTI'        => { threshold: 345.21, op: :lte,                    meaning: 'Reinvestment trigger' },
}

# ---------------------------------------------------------------------------
# Parse threshold numbers from the latest DownturnEvaluation report
# ---------------------------------------------------------------------------
def parse_thresholds(report_path)
  thresholds = {}
  return thresholds unless report_path && File.exist?(report_path)

  in_table = false
  File.readlines(report_path).each do |line|
    in_table = true  if line.include?('Fire Action At')
    in_table = false if in_table && line.strip.empty?
    next unless in_table && line.start_with?('|') && !line.include?('---') && !line.include?('Fire Action At') && !line.include?('Indicator')

    cols = line.split('|').map(&:strip).reject(&:empty?)
    next if cols.length < 3

    indicator_raw = cols[0].downcase
    action_col    = cols[2].gsub(/\*+/, '').gsub(/[[:space:]]+/, ' ').strip

    case indicator_raw
    when /vix/
      if (m = action_col.match(/(\d+(?:\.\d+)?)/))
        thresholds['VIX'] = m[1].to_f
      end
    when /sahm/
      if (m = action_col.match(/(\d+\.\d+)/))
        thresholds['SAHM'] = m[1].to_f
      end
    when /unemployment/
      if (m = action_col.match(/(\d+\.\d+)/))
        thresholds['UNEMP'] = m[1].to_f
      end
    when /cpi/
      if (m = action_col.match(/(\d+(?:\.\d+)?)%/))
        thresholds['CPI'] = m[1].to_f
      end
    when /10y|ten.year|yield/
      if (m = action_col.match(/(\d+\.\d+)/))
        thresholds['TNX'] = m[1].to_f
      end
    when /cape/
      if (m = action_col.match(/(\d+(?:\.\d+)?)/))
        thresholds['CAPE'] = m[1].to_f
      end
    when /vti/
      if (m = action_col.match(/\$?([\d,]+\.\d+)/))
        thresholds['VTI'] = m[1].gsub(',', '').to_f
      end
    end
  end

  thresholds
end

# ---------------------------------------------------------------------------
# HTTP helpers
# ---------------------------------------------------------------------------
CBOE_VIX_URL = 'https://cdn.cboe.com/api/global/us_indices/daily_prices/VIX_History.csv'
CBOE_SPX_URL = 'https://cdn.cboe.com/api/global/us_indices/daily_prices/SPX_History.csv'
ACCOUNTS_GLOB = File.expand_path('../../src/downloads/*-VanguardAccounts.csv', __dir__)

def http_get(url)
  uri = URI(url)
  req = Net::HTTP::Get.new(uri)
  req['User-Agent'] = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36'
  req['Accept']     = 'text/html,application/json,*/*'

  Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https', open_timeout: 10, read_timeout: 20) do |http|
    http.request(req)
  end
end

def fetch_cboe_closes(url, close_col)
  res = http_get(url)
  raise "CBOE HTTP #{res.code}" unless res.is_a?(Net::HTTPSuccess)

  lines  = res.body.strip.split("\n")
  header = lines.shift.split(',').map(&:strip)
  close_idx = header.index(close_col)
  raise "No '#{close_col}' column in CBOE response (got: #{header.join(', ')})" unless close_idx

  closes = lines.map { |l| l.split(',')[close_idx]&.strip.to_f }.reject(&:zero?)
  raise "No close prices in CBOE response" if closes.empty?

  closes
rescue => e
  warn "  [WARN] CBOE fetch failed (#{url}): #{e.message}"
  nil
end

def fetch_vix_price
  closes = fetch_cboe_closes(CBOE_VIX_URL, 'CLOSE')
  closes&.last
end

def fetch_sp500_200ma
  closes = fetch_cboe_closes(CBOE_SPX_URL, 'SPX')
  return nil unless closes

  price  = closes.last
  window = closes.last([closes.length, 200].min)
  ma200  = window.sum / window.length.to_f

  { price: price, ma200: ma200, days_used: window.length }
rescue => e
  warn "  [WARN] S&P 200MA fetch failed: #{e.message}"
  nil
end

# Read VTI share price from the most recently downloaded VanguardAccounts CSV.
# The accounts file is generated by `bundle exec ruby src/vanguard/fetch_holdings.rb`.
def fetch_vti_price_from_accounts
  files = Dir.glob(ACCOUNTS_GLOB).sort
  return nil if files.empty?

  latest = files.last
  File.readlines(latest).each do |line|
    cols = line.split(',')
    return cols[4].to_f if cols[2]&.strip == 'VTI' && cols[4].to_f > 0  # Share Price column (index 4)
  end
  nil
rescue => e
  warn "  [WARN] VTI accounts fetch failed: #{e.message}"
  nil
end

def fetch_fred_series(series_id, units_param: nil)
  raise "FRED_API_KEY not set" unless FRED_API_KEY && !FRED_API_KEY.empty?

  params = { series_id: series_id, api_key: FRED_API_KEY, sort_order: 'desc', limit: 3, file_type: 'json' }
  params[:units] = units_param if units_param

  uri = URI('https://api.stlouisfed.org/fred/series/observations')
  uri.query = URI.encode_www_form(params)

  res = Net::HTTP.get_response(uri)
  raise "FRED HTTP #{res.code} for #{series_id}" unless res.is_a?(Net::HTTPSuccess)

  data = JSON.parse(res.body)
  raise "FRED API error: #{data['error_message']}" if data['error_message']

  obs = data['observations'].reject { |o| o['value'] == '.' }
  raise "No FRED observations for #{series_id}" if obs.empty?

  obs.first['value'].to_f
rescue => e
  warn "  [WARN] FRED fetch failed for #{series_id}: #{e.message}"
  nil
end

def fetch_cape
  res = http_get('https://www.multpl.com/shiller-pe')
  raise "Multpl HTTP #{res.code}" unless res.is_a?(Net::HTTPSuccess)

  # Page contains a <div id="current-value"> or similar; try multiple patterns
  body = res.body
  if (m = body.match(/id="current"[^>]*>[\s\S]*?(\d{2,3}\.\d{1,2})/))
    return m[1].to_f
  end
  if (m = body.match(/<div[^>]+class="[^"]*current[^"]*"[^>]*>\s*([\d.]+)/))
    return m[1].to_f
  end
  # Broader fallback: find the first standalone ratio number in the 20-50 range
  nums = body.scan(/\b(\d{2}\.\d{1,2})\b/).flatten.map(&:to_f).select { |n| n > 15 && n < 60 }
  return nums.first if nums.any?

  raise "Could not parse CAPE from multpl.com"
rescue => e
  warn "  [WARN] CAPE fetch failed: #{e.message}"
  nil
end

# ---------------------------------------------------------------------------
# State management
# ---------------------------------------------------------------------------
def load_state
  return default_state unless File.exist?(STATE_FILE)
  JSON.parse(File.read(STATE_FILE))
rescue => e
  warn "  [WARN] Could not load state: #{e.message}"
  default_state
end

def default_state
  {
    'vix_above_25_dates' => [],
    'last_notified'      => {},
    'fred_cache'         => {},
    'cape_cache'         => nil,
  }
end

def save_state(state)
  File.write(STATE_FILE, JSON.pretty_generate(state))
rescue => e
  warn "  [WARN] Could not save state: #{e.message}"
end

# ---------------------------------------------------------------------------
# Cache helpers
# ---------------------------------------------------------------------------
def cache_valid?(entry, ttl)
  return false unless entry && entry['fetched_at']
  Time.now - Time.parse(entry['fetched_at']) < ttl
rescue
  false
end

def fred_cached(state, series_id)
  entry = state.dig('fred_cache', series_id)
  return entry['value'] if cache_valid?(entry, FRED_CACHE_TTL)
  nil
end

def cape_cached(state)
  entry = state['cape_cache']
  return entry['value'] if cache_valid?(entry, CAPE_CACHE_TTL)
  nil
end

# ---------------------------------------------------------------------------
# Notification
# ---------------------------------------------------------------------------
def send_notification(title, body)
  safe_title = title.gsub('"', "'").gsub(/[\\]/, '')
  safe_body  = body.gsub('"', "'").gsub(/[\\]/, '')
  script = %(display notification "#{safe_body}" with title "#{safe_title}" sound name "Basso")
  system('osascript', '-e', script)
end

def should_notify?(key, state)
  last = state.dig('last_notified', key)
  return true unless last
  Time.now - Time.parse(last) > NOTIFY_COOLDOWN
rescue
  true
end

# ---------------------------------------------------------------------------
# Trigger evaluation
# ---------------------------------------------------------------------------
def evaluate_trigger(key, config, live_value, state)
  return nil if live_value.nil?

  triggered = case config[:op]
  when :gte         then live_value >= config[:threshold]
  when :lte         then live_value <= config[:threshold]
  when :below_200ma
    return nil unless live_value.is_a?(Hash)
    live_value[:price] < live_value[:ma200]
  else false
  end

  # VIX requires sustained 3+ calendar days
  if key == 'VIX'
    today = Date.today.to_s
    dates = state['vix_above_25_dates'] || []
    if live_value >= config[:threshold]
      dates << today unless dates.include?(today)
    else
      dates = []  # reset streak if VIX drops below threshold
    end
    state['vix_above_25_dates'] = dates
    triggered = dates.length >= (config[:sustained_days] || 3)
  end

  return nil unless triggered

  display_value = if live_value.is_a?(Hash)
    "#{live_value[:price].round(1)} vs 200d MA #{live_value[:ma200].round(1)}"
  elsif live_value < 1
    live_value.round(3).to_s
  elsif live_value < 10
    live_value.round(2).to_s
  else
    live_value.round(2).to_s
  end

  threshold_display = config[:threshold] ? config[:threshold].to_s : 'below 200-day MA'

  { key: key, current: display_value, threshold: threshold_display, meaning: config[:meaning] }
end

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main
  puts "=== Invest Trigger Check: #{Time.now.strftime('%Y-%m-%d %H:%M:%S')} ==="

  # 1. Find latest report and parse thresholds
  report_path = Dir.glob(REPORT_GLOB).max_by { |f| File.basename(f) }
  if report_path
    puts "Report: #{File.basename(report_path)}"
  else
    warn "  [WARN] No DownturnEvaluation report found — using hardcoded thresholds"
  end

  parsed = parse_thresholds(report_path)
  triggers = DEFAULTS.transform_values(&:dup)
  parsed.each do |key, val|
    triggers[key][:threshold] = val if triggers[key]
  end

  # 2. Load state
  state = load_state

  # 3. Fetch live data
  puts "Fetching live data..."
  live = {}

  # CBOE (free, no auth, official source) for VIX and S&P 500
  # VTI price from latest downloaded VanguardAccounts CSV
  price_cache = state['price_cache'] || {}

  if cache_valid?(price_cache['VIX'], PRICE_CACHE_TTL)
    live['VIX'] = price_cache['VIX']['value']
    puts "  VIX: #{live['VIX']} (cached)"
  else
    live['VIX'] = fetch_vix_price
    if live['VIX']
      price_cache['VIX'] = { 'value' => live['VIX'], 'fetched_at' => Time.now.iso8601 }
      puts "  VIX: #{live['VIX']} (fresh from CBOE)"
    end
  end

  if cache_valid?(price_cache['VTI'], PRICE_CACHE_TTL)
    live['VTI'] = price_cache['VTI']['value']
    puts "  VTI: #{live['VTI']} (cached)"
  else
    live['VTI'] = fetch_vti_price_from_accounts
    if live['VTI']
      price_cache['VTI'] = { 'value' => live['VTI'], 'fetched_at' => Time.now.iso8601 }
      accounts_file = Dir.glob(ACCOUNTS_GLOB).sort.last
      puts "  VTI: #{live['VTI']} (from #{File.basename(accounts_file || 'N/A')})"
    end
  end

  if cache_valid?(price_cache['SP500'], PRICE_CACHE_TTL)
    cached_sp = price_cache['SP500']
    live['SP500'] = { price: cached_sp['price'], ma200: cached_sp['ma200'], days_used: cached_sp['days_used'] }
    puts "  SP500: #{cached_sp['price']&.round(1)} vs 200d MA #{cached_sp['ma200']&.round(1)} (cached)"
  else
    live['SP500'] = fetch_sp500_200ma
    if live['SP500']
      price_cache['SP500'] = {
        'price' => live['SP500'][:price], 'ma200' => live['SP500'][:ma200],
        'days_used' => live['SP500'][:days_used], 'fetched_at' => Time.now.iso8601
      }
      puts "  SP500: #{live['SP500'][:price].round(1)} vs 200d MA #{live['SP500'][:ma200].round(1)} (fresh from CBOE, #{live['SP500'][:days_used]}d)"
    end
  end

  state['price_cache'] = price_cache

  # FRED (cached up to 6h)
  fred_series = {
    'SAHM'  => { id: 'SAHMREALTIME', units: nil },
    'UNEMP' => { id: 'UNRATE',       units: nil },
    'CPI'   => { id: 'CPIAUCSL',     units: 'pc1' },
    'TNX'   => { id: 'DGS10',        units: nil },
  }

  fred_series.each do |key, cfg|
    cached = fred_cached(state, cfg[:id])
    if cached
      live[key] = cached
      puts "  #{key}: #{cached} (cached)"
    else
      val = fetch_fred_series(cfg[:id], units_param: cfg[:units])
      live[key] = val
      if val
        state['fred_cache'] ||= {}
        state['fred_cache'][cfg[:id]] = { 'value' => val, 'fetched_at' => Time.now.iso8601 }
        puts "  #{key}: #{val} (fresh)"
      end
    end
  end

  # CAPE (cached up to 24h)
  cape_val = cape_cached(state)
  if cape_val
    live['CAPE'] = cape_val
    puts "  CAPE: #{cape_val} (cached)"
  else
    cape_val = fetch_cape
    live['CAPE'] = cape_val
    if cape_val
      state['cape_cache'] = { 'value' => cape_val, 'fetched_at' => Time.now.iso8601 }
      puts "  CAPE: #{cape_val} (fresh)"
    end
  end

  # 4. Evaluate triggers
  puts "Evaluating triggers..."
  fired = []

  triggers.each do |key, config|
    result = evaluate_trigger(key, config, live[key], state)
    if result
      fired << result
      puts "  [TRIGGERED] #{key}: #{result[:current]} — #{result[:meaning]}"
    else
      val = live[key]
      val_display = val.is_a?(Hash) ? "#{val[:price]&.round(1)} vs MA #{val[:ma200]&.round(1)}" : val&.round(3)
      puts "  [OK] #{key}: #{val_display || 'N/A'} (threshold: #{config[:threshold] || 'below 200d MA'})"
    end
  end

  # 5. Send notifications for triggered indicators
  if fired.empty?
    puts "No triggers active. All clear."
  else
    puts "\n#{fired.length} trigger(s) active:"
    fired.each do |t|
      if should_notify?(t[:key], state)
        title = "Invest Alert: #{t[:key]}"
        body  = "#{t[:key]} at #{t[:current]} (trigger: #{t[:threshold]}). #{t[:meaning]}."
        send_notification(title, body)
        state['last_notified'] ||= {}
        state['last_notified'][t[:key]] = Time.now.iso8601
        puts "  Notified: #{t[:key]}"
      else
        puts "  Suppressed (cooldown): #{t[:key]}"
      end
    end
  end

  # 6. Save state
  save_state(state)
  puts "State saved to #{STATE_FILE}"
  puts "Done."
end

main
