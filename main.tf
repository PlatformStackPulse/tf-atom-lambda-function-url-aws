resource "aws_lambda_function_url" "this" {
  count = module.this.enabled ? 1 : 0

  function_name      = var.function_name
  authorization_type = var.authorization_type
  qualifier          = var.qualifier

  dynamic "cors" {
    for_each = var.cors_configuration != null ? [var.cors_configuration] : []
    content {
      allow_credentials = cors.value.allow_credentials
      allow_headers     = cors.value.allow_headers
      allow_methods     = cors.value.allow_methods
      allow_origins     = cors.value.allow_origins
      expose_headers    = cors.value.expose_headers
      max_age           = cors.value.max_age
    }
  }
}
