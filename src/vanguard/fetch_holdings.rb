#!/usr/bin/env ruby
# Fetch Vanguard holdings via Plaid Investments API
# Run: bundle exec ruby src/fetch_holdings.rb
# Requires PLAID_ACCESS_TOKEN_VANGUARD in .env (run plaid_setup.rb first)

require 'bundler/setup'
require 'plaid'

ROOT     = File.expand_path('..', __dir__)
ENV_PATH = File.join(ROOT, '.env')

def load_env
  return unless File.exist?(ENV_PATH)
  File.readlines(ENV_PATH).each do |line|
    line = line.strip
    next if line.empty? || line.start_with?('#')
    key, value = line.split('=', 2)
    ENV[key] = value if key && value
  end
end

load_env

access_token = ENV['PLAID_ACCESS_TOKEN_VANGUARD']
abort 'Missing PLAID_ACCESS_TOKEN_VANGUARD — run plaid_setup.rb first' unless access_token

env_name   = ENV.fetch('PLAID_ENV', 'sandbox')
secret_key = env_name == 'sandbox' ? 'PLAID_SANDBOX_SECRET' : 'PLAID_DEVELOPMENT_SECRET'

configuration = Plaid::Configuration.new
configuration.server_index = Plaid::Configuration::Environment[env_name]
configuration.api_key['PLAID-CLIENT-ID'] = ENV['PLAID_CLIENT_ID']
configuration.api_key['PLAID-SECRET']    = ENV[secret_key]

api_client = Plaid::ApiClient.new(configuration)
client     = Plaid::PlaidApi.new(api_client)

puts "Fetching holdings from Plaid [#{env_name}]..."

request  = Plaid::InvestmentsHoldingsGetRequest.new(access_token: access_token)
response = client.investments_holdings_get(request)

securities = response.securities.each_with_object({}) { |s, h| h[s.security_id] = s }
holdings   = response.holdings.sort_by { |h| -(h.institution_value || 0) }

puts "\n#{'=' * 72}"
puts "VANGUARD HOLDINGS — #{Time.now.strftime('%Y-%m-%d %H:%M')}"
puts "#{'=' * 72}"
puts format("%-8s  %-38s  %10s  %10s  %14s", 'Symbol', 'Name', 'Shares', 'Price', 'Value')
puts '-' * 72

total = 0.0
holdings.each do |h|
  sec    = securities[h.security_id]
  next unless sec

  symbol = sec.ticker_symbol || 'N/A'
  name   = (sec.name || '').slice(0, 37)
  shares = h.quantity || 0
  price  = h.institution_price || sec.close_price || 0
  value  = h.institution_value || (shares * price)
  total += value

  puts format("%-8s  %-38s  %10.4f  %10.2f  %14.2f", symbol, name, shares, price, value)
end

puts '-' * 72
puts format("%-61s  %14.2f", 'TOTAL', total)
puts '=' * 72

# Accounts summary
unless response.accounts.empty?
  puts "\nACCOUNTS"
  puts '-' * 40
  response.accounts.each do |acct|
    balance = acct.balances&.current || 0
    puts format("  %-30s  %10.2f", acct.name || acct.account_id, balance)
  end
end
