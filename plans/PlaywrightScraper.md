# Playwright Scraper — Config-Driven Architecture

## Context

Empower (401k) and Optum HSA have no accessible API for personal use. Playwright browser
automation with session persistence is the zero-cost approach. Architecture is fully
config-driven: adding a new scraper requires only a YAML block — no Ruby subclass needed.
Subclassing remains available as an escape hatch for sites with complex multi-step flows.

---

## Prerequisites

```bash
node --version              # need v18+, else: brew install node
npx playwright install chromium
```

Gemfile additions:
```ruby
gem 'playwright-ruby-client'
```
(`psych` is stdlib in Ruby 3+, no gem needed)

---

## Directory Structure

```
src/
  scrapers/
    base_scraper.rb         # Config-driven — owns all scraping logic
    browser_session.rb      # Browser/context factory (stealth, storage state)
  config/
    scrapers.yml            # All scraper definitions: URLs, actions, selectors
  runner.rb                 # CLI entry point — discovers scrapers from YAML
state/                      # gitignored — session JSON per scraper key
src/data/                   # gitignored — output JSON per scraper key
```

No individual scraper files for standard cases.

---

## Config File — `src/config/scrapers.yml`

Full schema. Every key is optional except `name`, `login_url`, `login_pattern`,
`wait_for_url_pattern`.

```yaml
empower:
  name: "Empower 401k"
  login_url: "https://participant.empower-retirement.com/"
  post_login_url: "https://participant.empower-retirement.com/participant/#/accounts"
  login_pattern: "login|signin|auth"
  username_env: "EMPOWER_USERNAME"
  wait_for_url_pattern: 'participant\.empower|dashboard|accounts|holdings'
  login_timeout_ms: 180000

  # Scalar values → flat output keys
  fields:
    - key: total_balance
      selector: '[class*="total-balance"], [class*="accountBalance"]'
      transform: float

  # Repeating rows → array of objects
  collections:
    - key: holdings
      row_selector: '[class*="fund"], [class*="holding"], [class*="investment"]'
      fields:
        - key: name
          selector: '[class*="name"], [class*="fund-name"]'
        - key: value
          selector: '[class*="value"], [class*="balance"]'
          transform: float
        - key: percent
          selector: '[class*="percent"], [class*="allocation"]'
          transform: float

optum:
  name: "Optum HSA"
  login_url: "https://www.optumbank.com/sign-in.html"
  login_pattern: "sign-in|login|signin"
  username_env: "OPTUM_USERNAME"
  wait_for_url_pattern: 'optumbank\.com\/(?!sign-in)|dashboard|accounts|hsa'
  login_timeout_ms: 180000

  # Pre-scrape interactions run before field extraction
  actions:
    - type: click_if_present
      selector: '[class*="invest"], a[href*="invest"]'

  fields:
    - key: hsa_cash_balance
      selector: '[class*="hsa-balance"], [class*="availableBalance"]'
      transform: float
    - key: investment_balance
      selector: '[class*="invest-balance"], [class*="investmentValue"]'
      transform: float
    - key: total_balance
      derived: "hsa_cash_balance + investment_balance"
```

### YAML Schema Reference

| Key | Type | Purpose |
|-----|------|---------|
| `name` | string | Display name in output |
| `login_url` | string | Page to navigate to first |
| `post_login_url` | string | Navigate here after login (optional) |
| `login_pattern` | regex string | URL pattern that means "not logged in" |
| `username_env` | string | .env key for pre-filling username field |
| `wait_for_url_pattern` | regex string | URL pattern confirming successful login |
| `login_timeout_ms` | int | Max ms to wait for manual login (default 180000) |
| `actions[]` | list | Pre-scrape interactions (see action types below) |
| `fields[]` | list | Scalar values to extract |
| `fields[].key` | string | Output key name |
| `fields[].selector` | string | CSS selector |
| `fields[].transform` | `float` \| `string` | Value coercion (default: string) |
| `fields[].derived` | string | Arithmetic expression over prior field keys |
| `collections[]` | list | Repeating row groups → arrays |
| `collections[].row_selector` | string | CSS selector for each row |
| `collections[].fields[]` | list | Same as `fields[]` above |

### Action Types

| `type` | Behaviour |
|--------|-----------|
| `click_if_present` | Clicks element if found; skips silently if absent |
| `click` | Clicks element; raises if not found |
| `wait_for_load` | Calls `wait_for_load_state('networkidle')` |
| `goto` | Navigates to `url` key |

---

## `src/scrapers/browser_session.rb`

```ruby
require 'fileutils'

module BrowserSession
  SESSION_DIR = File.expand_path('../../../state', __FILE__)

  def self.build_context(playwright, session_file:, headless: true)
    FileUtils.mkdir_p(SESSION_DIR)

    browser = playwright.chromium.launch(
      headless: headless,
      args: ['--disable-blink-features=AutomationControlled']
    )

    opts = {
      user_agent:  'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36',
      locale:      'en-US',
      timezone_id: 'America/Chicago',
      viewport:    { width: 1280, height: 800 }
    }
    opts[:storage_state] = session_file if File.exist?(session_file)

    context = browser.new_context(**opts)
    context.add_init_script("Object.defineProperty(navigator,'webdriver',{get:()=>undefined})")

    [browser, context]
  end

  def self.save(context, session_file)
    context.storage_state(path: session_file)
    puts "  Session saved → #{session_file}"
  end

  def self.session_path(key)
    File.join(SESSION_DIR, "#{key}_session.json")
  end
end
```

---

## `src/scrapers/base_scraper.rb`

Fully config-driven. `fetch_data` interprets YAML — no override needed for standard scrapers.

```ruby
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
        page.query_selector_all(coll['row_selector']).filter_map do |row|
          obj = {}
          coll['fields'].each { |f| obj[f['key'].to_sym] = scrape_value(row, f) }
          obj.values.all?(&:nil?) ? nil : obj
        end
    end

    result
  end

  private

  def name           = @config['name']
  def login_url      = @config['login_url']
  def post_login_url = @config['post_login_url']

  def login_pattern
    Regexp.new(@config['login_pattern'], Regexp::IGNORECASE)
  end

  def wait_for_url_pattern
    Regexp.new(@config['wait_for_url_pattern'], Regexp::IGNORECASE)
  end

  def session_expired?(page) = page.url.match?(login_pattern)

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
    page.wait_for_load_state('networkidle')
  end

  def execute_actions(page)
    (@config['actions'] || []).each do |action|
      case action['type']
      when 'click_if_present'
        el = page.query_selector(action['selector'])
        if el
          el.click
          page.wait_for_load_state('networkidle')
        end
      when 'click'
        page.click(action['selector'])
        page.wait_for_load_state('networkidle')
      when 'wait_for_load'
        page.wait_for_load_state('networkidle')
      when 'goto'
        page.goto(action['url'])
        page.wait_for_load_state('networkidle')
      end
    end
  end

  def scrape_value(context, field)
    el   = context.query_selector(field['selector'])
    text = el&.inner_text&.strip
    return nil if text.nil? || text.empty?

    case field['transform']
    when 'float'  then text.gsub(/[^0-9.]/, '').to_f
    else text
    end
  end

  def eval_derived(expr, result)
    # Safe eval: only allows arithmetic over known numeric result keys
    resolved = expr.gsub(/[a-z_]+/) do |key|
      val = result[key.to_sym]
      val.is_a?(Numeric) ? val.to_s : '0'
    end
    eval(resolved).to_f  # expression contains only numbers and operators at this point
  end

  def write_output(result)
    FileUtils.mkdir_p(DATA_DIR)
    path = File.join(DATA_DIR, "#{@key}.json")
    File.write(path, JSON.pretty_generate(result))
    puts "  Output → #{path}"
  end

  def npx_playwright_path
    npx = `which npx`.strip
    raise "npx not found — install Node.js first" if npx.empty?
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
```

---

## `src/runner.rb` — CLI Entry Point

Discovers all scraper keys from YAML — no hardcoded list.

```ruby
#!/usr/bin/env ruby
# bundle exec ruby src/runner.rb              # run all
# bundle exec ruby src/runner.rb empower      # run one
# FORCE_LOGIN=1 bundle exec ruby src/runner.rb empower

require 'psych'
$LOAD_PATH.unshift File.expand_path('scrapers', __dir__)
require 'base_scraper'

CONFIG_PATH = File.expand_path('config/scrapers.yml', __dir__)
all_keys    = Psych.load_file(CONFIG_PATH).keys
targets     = ARGV.empty? ? all_keys : ARGV

targets.each do |key|
  unless all_keys.include?(key)
    warn "Unknown scraper: #{key}. Available: #{all_keys.join(', ')}"
    next
  end
  BaseScraper.new(key).run
end
```

---

## Adding a New Scraper

**Zero Ruby required for standard cases.** One YAML block:

```yaml
ally:
  name: "Ally Bank"
  login_url: "https://secure.ally.com/"
  post_login_url: "https://secure.ally.com/dashboard"
  login_pattern: 'secure\.ally\.com\/$'
  username_env: "ALLY_USERNAME"
  wait_for_url_pattern: 'secure\.ally\.com\/dashboard'
  fields:
    - key: checking_balance
      selector: '[class*="checking"] [class*="balance"]'
      transform: float
    - key: savings_balance
      selector: '[class*="savings"] [class*="balance"]'
      transform: float
    - key: total_balance
      derived: "checking_balance + savings_balance"
```

Runner picks it up automatically — no code changes.

### Escape Hatch: Subclass for Complex Flows

Only needed for sites with logic that can't express in YAML (multi-step navigation,
conditional branching, CAPTCHA handling):

```ruby
# src/scrapers/complex_site_scraper.rb
require_relative 'base_scraper'

class ComplexSiteScraper < BaseScraper
  def initialize = super('complex_site')

  def fetch_data(page)
    # custom multi-step logic here
    page.click('#step-one')
    page.wait_for_selector('#step-two')
    # ...
    { total_balance: 12345.67 }
  end
end
```

Register in runner by requiring the file and adding to targets check if needed.

---

## .gitignore additions

```
state/
src/data/
```

## .env additions

```bash
EMPOWER_USERNAME=your@email.com
OPTUM_USERNAME=your@email.com
```

---

## Selector Discovery

After first login, selectors in YAML are best-guess. Refine them:

1. `FORCE_LOGIN=1 bundle exec ruby src/runner.rb empower`
2. Browser opens — complete login + 2FA
3. Cmd+Option+I → right-click balance element → Inspect
4. Copy selector → update `src/config/scrapers.yml`
5. Re-run headless to verify

---

## Verification

```bash
node --version                                           # v18+
bundle install
bundle exec playwright install chromium
FORCE_LOGIN=1 bundle exec ruby src/runner.rb empower    # interactive login
bundle exec ruby src/runner.rb empower                  # headless, uses saved session
cat src/data/empower.json                               # verify output structure
bundle exec ruby src/runner.rb                          # run all scrapers
```
