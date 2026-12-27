aws_region            = "us-east-1"
project_name          = "mcp-platform"
environment           = "dev"
cognito_domain_prefix = "replace-with-globally-unique-prefix"

cognito_callback_urls = [
  "http://localhost:3000/callback"
]

cognito_logout_urls = [
  "http://localhost:3000/"
]

enable_waf                = true
api_throttle_burst_limit  = 100
api_throttle_rate_limit   = 50
waf_rate_limit            = 2000
