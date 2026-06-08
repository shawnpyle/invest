require 'bundler/setup'
require 'playwright'
require 'json'
require 'fileutils'
require 'psych'
require_relative 'browser_session'

class BaseScraper
  ROOT        = File.expand_path('../../..', __FILE__)
  CONFIG_PATH = File.join(ROOT, 'src/config/scrapers.yml')
  DATA_DIR    = File.join(ROOT, 'src/data')

  def initialize(key, config_override: {})
    @key    = key.to_s
    all     = Psych.load_file(CONFIG_PATH)
    @config = (all[@key] || {}).merge(config_override.transform_keys(&:to_s))
    raise ArgumentError, "No config found for scraper key: #{@key}" if @config.empty?
    load_env
  end

  def run(force_login: ENV['FORCE_LOGIN'] == '1')
    puts "\n[#{name}] Starting..."
    session_file = BrowserSession.session_path(@key)
    needs_login  = force_login || !File.exist?(session_file)

    Playwright.create(playwright_cli_executable_path: npx_playwright_path) do |pw|
      browser, context = BrowserSession.build_context(pw,
        session_file: session_file,
        headless:     !needs_login
      )
      page = context.new_page
      page.goto(login_url)

      if needs_login || session_expired?(page)
        interactive_login(page, context, session_file)
      end

      navigate_post_login(page)
      result = fetch_data(page).merge(account: name, fetched_at: Time.now.utc.iso8601)
      write_output(result)

      total = result[:total_balance] || result.values.grep(Numeric).sum
      puts "[#{name}] Done. Total: $#{'%.2f' % total}"

      browser.close
    end
  end

  # Subclasses may override for complex flows; standard scrapers do not need to.
  def fetch_data(page)
    execute_actions(page)
    result = {}

    (@config['fields'] || []).each do |field|
      result[field['key'].to_sym] =
        if field['derived']
          eval_derived(field['derived'], result)
        else
          scrape_value(page, field)
        end
    end

    (@config['collections'] || []).each do |coll|
      result[coll['key'].to_sym] =
        page.query_selector_all(coll['row_selector']).map do |row|
          obj = {}
          coll['fields'].each { |f| obj[f['key'].to_sym] = scrape_value(row, f) }
          obj.values.all?(&:nil?) ? nil : obj
        end.compact
    end

    result
  end

  private

  def name;           @config['name'];           end
  def login_url;      @config['login_url'];      end
  def post_login_url; @config['post_login_url']; end

  def login_pattern
    Regexp.new(@config['login_pattern'], Regexp::IGNORECASE)
  end

  def wait_for_url_pattern
    Regexp.new(@config['wait_for_url_pattern'], Regexp::IGNORECASE)
  end

  def session_expired?(page)
    page.url.match?(login_pattern)
  end

  def interactive_login(page, context, session_file)
    puts "  Interactive login required — complete login + 2FA in the browser window."
    username_key = @config['username_env']
    if username_key && ENV[username_key]
      page.fill('input[name="username"], input[id*="user"], input[type="email"]',
                ENV[username_key]) rescue nil
    end
    timeout_ms = @config.fetch('login_timeout_ms', 180_000).to_i
    page.wait_for_url(wait_for_url_pattern, timeout: timeout_ms)
    puts "  Login detected."
    BrowserSession.save(context, session_file)
  end

  def navigate_post_login(page)
    url = post_login_url
    return if url.nil? || url.empty?
    page.goto(url)
    page.wait_for_load_state(state: 'networkidle')
  end

  def execute_actions(page)
    (@config['actions'] || []).each do |action|
      case action['type']
      when 'click_if_present'
        el = page.query_selector(action['selector'])
        if el
          el.click
          page.wait_for_load_state(state: 'networkidle')
        end
      when 'click'
        page.click(action['selector'])
        page.wait_for_load_state(state: 'networkidle')
      when 'wait_for_load'
        page.wait_for_load_state(state: 'networkidle')
      when 'goto'
        page.goto(action['url'])
        page.wait_for_load_state(state: 'networkidle')
      end
    end
  end

  def scrape_value(context, field)
    el   = context.query_selector(field['selector'])
    text = el&.inner_text&.strip
    return nil if text.nil? || text.empty?

    case field['transform']
    when 'float' then text.gsub(/[^0-9.]/, '').to_f
    else text
    end
  end

  def eval_derived(expr, result)
    resolved = expr.gsub(/[a-z_]+/) do |key|
      val = result[key.to_sym]
      val.is_a?(Numeric) ? val.to_s : '0'
    end
    eval(resolved).to_f
  end

  def write_output(result)
    FileUtils.mkdir_p(DATA_DIR)
    path = File.join(DATA_DIR, "#{@key}.json")
    File.write(path, JSON.pretty_generate(result))
    puts "  Output → #{path}"
  end

  def npx_playwright_path
    npx = `which npx`.strip
    raise "npx not found — install Node.js first (brew install node)" if npx.empty?
    "#{npx} playwright"
  end

  def load_env
    path = File.join(ROOT, '.env')
    return unless File.exist?(path)
    File.readlines(path).each do |line|
      line = line.strip
      next if line.empty? || line.start_with?('#')
      k, v = line.split('=', 2)
      ENV[k] = v if k && v
    end
  end
end
