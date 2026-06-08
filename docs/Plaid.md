  1. Register app at plaid.com → get client_id + secret (free)
  2. Run Plaid Link once in browser → authorize Vanguard → get access_token
  3. Store token in .env
  4. Claude calls /investments/holdings/get → full holdings data on every run


  Plaid API: https://plaid.com/docs/api/products/auth/
