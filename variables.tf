variable "function_name" {
  description = "Name or ARN of the Lambda function"
  type        = string
  validation {
    condition     = length(var.function_name) > 0
    error_message = "function_name must not be empty."
  }
}

variable "authorization_type" {
  description = "Type of authentication (NONE or AWS_IAM)"
  type        = string
  default     = "NONE"
  validation {
    condition     = contains(["NONE", "AWS_IAM"], var.authorization_type)
    error_message = "authorization_type must be NONE or AWS_IAM."
  }
}

variable "qualifier" {
  description = "Alias name or version number for the function URL"
  type        = string
  default     = null
}

variable "cors_configuration" {
  description = "CORS configuration for the function URL"
  type = object({
    allow_credentials = optional(bool, false)
    allow_headers     = optional(list(string), [])
    allow_methods     = optional(list(string), [])
    allow_origins     = optional(list(string), [])
    expose_headers    = optional(list(string), [])
    max_age           = optional(number, 0)
  })
  default = null
}
