#!/usr/bin/env ruby
# One-time setup: authenticates with Plaid, saves access_token to .env
# Run: bundle exec ruby src/plaid_setup.rb
# Sandbox credentials: username=user_good, password=pass_good

require 'bundler/setup'
require 'plaid'
require 'webrick'
require 'json'

ROOT = File.expand_path('..', __dir__)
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

abort 'Missing PLAID_CLIENT_ID in .env'      unless ENV['PLAID_CLIENT_ID']
abort 'Missing PLAID_SANDBOX_SECRET in .env' unless ENV['PLAID_SANDBOX_SECRET']

configuration = Plaid::Configuration.new
configuration.server_index = Plaid::Configuration::Environment['sandbox']
configuration.api_key['PLAID-CLIENT-ID'] = ENV['PLAID_CLIENT_ID']
configuration.api_key['PLAID-SECRET']    = ENV['PLAID_SANDBOX_SECRET']

api_client = Plaid::ApiClient.new(configuration)
client     = Plaid::PlaidApi.new(api_client)

puts 'Creating Plaid link token...'

user    = Plaid::LinkTokenCreateRequestUser.new(client_user_id: 'invest-ai-user')
request = Plaid::LinkTokenCreateRequest.new(
  user:          user,
  client_name:   'Invest AI',
  products:      ['investments'],
  country_codes: ['US'],
  language:      'en'
)
response   = client.link_token_create(request)
link_token = response.link_token

html = <<~HTML
  <!DOCTYPE html>
  <html>
  <head>
    <title>Connect Vanguard — Invest AI</title>
    <style>
      body { font-family: -apple-system, sans-serif; max-width: 500px; margin: 60px auto; padding: 0 20px; }
      button { padding: 12px 28px; font-size: 16px; background: #d32f2f; color: white; border: none; border-radius: 4px; cursor: pointer; }
      button:hover { background: #b71c1c; }
      code { background: #f5f5f5; padding: 2px 6px; border-radius: 3px; }
      #status { margin-top: 20px; color: #333; }
    </style>
  </head>
  <body>
    <h2>Connect Vanguard</h2>
    <p><strong>Sandbox test credentials:</strong><br>
       Username: <code>user_good</code><br>
       Password: <code>pass_good</code></p>
    <button id="link-btn">Connect Account</button>
    <p id="status"></p>
    <script src="https://cdn.plaid.com/link/v2/stable/link-initialize.js"></script>
    <script>
      const handler = Plaid.create({
        token: '#{link_token}',
        onSuccess: (public_token, metadata) => {
          document.getElementById('status').textContent = 'Exchanging token with Plaid...';
          fetch('/callback', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ public_token })
          })
          .then(r => r.json())
          .then(data => {
            document.getElementById('link-btn').style.display = 'none';
            document.getElementById('status').innerHTML = '<strong>' + data.message + '</strong>';
          })
          .catch(err => {
            document.getElementById('status').textContent = 'Error: ' + err.message;
          });
        },
        onExit: (err) => {
          if (err) document.getElementById('status').textContent = 'Plaid error: ' + err.display_message;
        }
      });
      document.getElementById('link-btn').onclick = () => handler.open();
    </script>
  </body>
  </html>
HTML

server = WEBrick::HTTPServer.new(
  Port:       8080,
  Logger:     WEBrick::Log.new(File::NULL),
  AccessLog:  []
)

server.mount_proc '/' do |_req, res|
  res.content_type = 'text/html'
  res.body = html
end

server.mount_proc '/callback' do |req, res|
  body         = JSON.parse(req.body)
  public_token = body['public_token']

  exchange_req  = Plaid::ItemPublicTokenExchangeRequest.new(public_token: public_token)
  exchange_resp = client.item_public_token_exchange(exchange_req)
  access_token  = exchange_resp.access_token

  File.open(ENV_PATH, 'a') { |f| f.puts "\nPLAID_ACCESS_TOKEN_VANGUARD=#{access_token}" }

  puts "\nSaved PLAID_ACCESS_TOKEN_VANGUARD to .env"
  puts "Next: bundle exec ruby src/fetch_holdings.rb"

  res.content_type = 'application/json'
  res.body = JSON.generate({ message: 'Done! Token saved. Close this tab and check your terminal.' })

  Thread.new { sleep 0.5; server.shutdown }
end

puts "Opening http://localhost:8080 ..."
system('open http://localhost:8080')
server.start
