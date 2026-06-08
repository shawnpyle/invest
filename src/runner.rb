#!/usr/bin/env ruby
# Run all scrapers or a specific one:
#   bundle exec ruby src/runner.rb              # all
#   bundle exec ruby src/runner.rb empower      # one
#   FORCE_LOGIN=1 bundle exec ruby src/runner.rb empower

require 'psych'
$LOAD_PATH.unshift File.expand_path('scraper', __dir__)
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
