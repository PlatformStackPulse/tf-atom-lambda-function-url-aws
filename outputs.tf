output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "function_url" {
  description = "The URL of the Lambda function"
  value       = try(aws_lambda_function_url.this[0].function_url, null)
}

output "url_id" {
  description = "Generated ID for the function URL"
  value       = try(aws_lambda_function_url.this[0].url_id, null)
}
