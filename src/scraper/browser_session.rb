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
      userAgent:  'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36',
      locale:     'en-US',
      timezoneId: 'America/Chicago',
      viewport:   { width: 1280, height: 800 }
    }
    opts[:storageState] = session_file if File.exist?(session_file)

    context = browser.new_context(**opts)
    context.add_init_script(script: "Object.defineProperty(navigator,'webdriver',{get:()=>undefined})")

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
