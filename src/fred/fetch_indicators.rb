#!/usr/bin/env ruby
# Fetches FRED economic indicators for use in downturn-eval.
# Requires FRED_API_KEY in ENV. Run via: (set -a; source .env; set +a; ruby src/fred/fetch_indicators.rb)

require 'net/http'
require 'json'
require 'uri'

api_key = ENV['FRED_API_KEY']
abort "Error: FRED_API_KEY is not set. Load it with: (set -a; source .env; set +a; ruby src/fred/fetch_indicators.rb)" unless api_key && !api_key.empty?

SERIES = [
  { id: 'SAHMREALTIME', name: 'Sahm Rule Recession Indicator', unit: '', trigger: '>= 0.50 = recession' },
  { id: 'UNRATE',       name: 'Unemployment Rate',             unit: '%', trigger: 'rising trend = concern' },
  { id: 'T10Y2Y',       name: 'Yield Curve (10Y minus 2Y)',    unit: '%', trigger: 'negative = inverted' },
  { id: 'DGS10',        name: '10-Year Treasury Yield',        unit: '%', trigger: '> 5.5% = rate shock' },
  { id: 'CPIAUCSL',     name: 'CPI Inflation (YoY)',           unit: '%', trigger: '> 4% = Fed risk; > 5% = concern', units_param: 'pc1' },
]

def fetch_observations(series_id, api_key, units_param = nil)
  params = {
    series_id: series_id,
    api_key: api_key,
    sort_order: 'desc',
    limit: 3,
    file_type: 'json',
  }
  params[:units] = units_param if units_param

  uri = URI('https://api.stlouisfed.org/fred/series/observations')
  uri.query = URI.encode_www_form(params)

  res = Net::HTTP.get_response(uri)
  raise "HTTP #{res.code}: #{res.body[0, 200]}" unless res.is_a?(Net::HTTPSuccess)

  data = JSON.parse(res.body)
  raise "API error: #{data['error_message']}" if data['error_message']

  data['observations'].reject { |o| o['value'] == '.' }
rescue => e
  [{ 'date' => 'error', 'value' => "FETCH FAILED: #{e.message}" }]
end

puts "## FRED Economic Indicators"
puts "Fetched: #{Time.now.strftime('%Y-%m-%d')}"
puts

SERIES.each do |s|
  obs = fetch_observations(s[:id], api_key, s[:units_param])
  latest = obs[0]
  prior  = obs[1]

  trend = if prior && latest['date'] != 'error'
    delta = latest['value'].to_f - prior['value'].to_f
    arrow = delta > 0 ? '↑' : delta < 0 ? '↓' : '→'
    "#{arrow} #{delta > 0 ? '+' : ''}#{'%.2f' % delta} from #{prior['value']}#{s[:unit]} (#{prior['date']})"
  else
    '(no prior)'
  end

  puts "### #{s[:name]} (#{s[:id]})"
  puts "  Latest : #{latest['value']}#{s[:unit]} on #{latest['date']}"
  puts "  Trend  : #{trend}"
  puts "  Trigger: #{s[:trigger]}"
  puts
end
