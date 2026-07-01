# Unit Tests for tf-atom-lambda-function-url-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
#
# NOTE: Assertions target plan-KNOWN values only (module enabled flag,
# resource count). Computed attributes like function_url / url_id are
# unknown under a mock provider and must not be asserted on.

mock_provider "aws" {}

variables {
  # tf-label context inputs
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module's own required input
  function_name = "eg-test-thing-fn"

  # optional inputs exercised for coverage
  authorization_type = "AWS_IAM"
  cors_configuration = {
    allow_origins = ["https://example.com"]
    allow_methods = ["GET", "POST"]
    max_age       = 300
  }
}

# ---------------------------------------------------------------------------
# Test: module creates the function URL when enabled (default)
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = length(aws_lambda_function_url.this) == 1
    error_message = "exactly one aws_lambda_function_url should be planned when enabled"
  }

  assert {
    condition     = aws_lambda_function_url.this[0].function_name == "eg-test-thing-fn"
    error_message = "function_name input should be passed through to the resource"
  }

  assert {
    condition     = aws_lambda_function_url.this[0].authorization_type == "AWS_IAM"
    error_message = "authorization_type input should be passed through to the resource"
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when the module is disabled"
  }

  assert {
    condition     = length(aws_lambda_function_url.this) == 0
    error_message = "no aws_lambda_function_url should be planned when disabled"
  }

  assert {
    condition     = output.function_url == null
    error_message = "function_url output should be null when the module is disabled"
  }

  assert {
    condition     = output.url_id == null
    error_message = "url_id output should be null when the module is disabled"
  }
}
