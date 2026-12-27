
output "cloudfront_url" {
  description = "Public HTTPS endpoint for the MCP API."
  value       = "https://${aws_cloudfront_distribution.this.domain_name}"
}

output "api_gateway_endpoint" {
  description = "Direct API Gateway endpoint. Restrict/disable direct access in production."
  value       = aws_apigatewayv2_api.this.api_endpoint
}

output "cognito_user_pool_id" {
  value = aws_cognito_user_pool.this.id
}

output "cognito_app_client_id" {
  value = aws_cognito_user_pool_client.mcp.id
}

output "cognito_hosted_ui_domain" {
  value = "https://${aws_cognito_user_pool_domain.this.domain}.auth.${var.aws_region}.amazoncognito.com"
}

output "dynamodb_table_names" {
  value = {
    clients = aws_dynamodb_table.clients.name
    grants  = aws_dynamodb_table.grants.name
    tokens  = aws_dynamodb_table.tokens.name
    notes   = aws_dynamodb_table.notes.name
  }
}

output "kms_signing_key_arn" {
  value = aws_kms_key.token_signing.arn
}
