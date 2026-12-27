variable "aws_region" {
  description = "AWS region for the regional application resources."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used to name AWS resources."
  type        = string
  default     = "mcp-platform"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "lambda_zip_path" {
  description = "Optional prebuilt Lambda ZIP. Leave null to package ./lambda."
  type        = string
  default     = null
}

variable "lambda_memory_size" {
  type    = number
  default = 512
}

variable "lambda_timeout" {
  type    = number
  default = 30
}

variable "api_throttle_burst_limit" {
  type    = number
  default = 100
}

variable "api_throttle_rate_limit" {
  type    = number
  default = 50
}

variable "cognito_domain_prefix" {
  description = "Globally unique Cognito hosted UI prefix."
  type        = string
}

variable "cognito_callback_urls" {
  description = "OAuth callback URLs for your MCP client/application."
  type        = list(string)
  default     = ["http://localhost:3000/callback"]
}

variable "cognito_logout_urls" {
  type    = list(string)
  default = ["http://localhost:3000/"]
}

variable "enable_waf" {
  description = "Create and attach an AWS WAFv2 Web ACL to CloudFront."
  type        = bool
  default     = true
}

variable "waf_rate_limit" {
  description = "Maximum requests per 5-minute period per IP before rate limiting."
  type        = number
  default     = 2000
}

variable "tags" {
  type    = map(string)
  default = {}
}
