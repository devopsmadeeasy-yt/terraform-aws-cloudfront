mock_provider "aws" {
  override_during = plan
  mock_resource "aws_cloudfront_distribution" {
    defaults = {
      domain_name = "dme-example.cloudfront.net"
    }
  }
}

variables {
  region      = "us-west-2"
  origin_name = "origin.example.com"
}

run "https_origin_contract" {
  command = plan
  assert {
    condition = (
      local.origin.app.domain_name == var.origin_name &&
      local.origin.app.custom_origin_config.origin_protocol_policy == "https-only" &&
      local.app_behavior.viewer_protocol_policy == "redirect-to-https" &&
      output.distribution_hostname == "dme-example.cloudfront.net"
    )
    error_message = "Expected HTTPS origin, viewer redirect, and mocked distribution hostname."
  }
}

run "cache_behavior_contract" {
  command = plan
  assert {
    condition = (
      local.app_behavior.cache_policy_id == "4135ea2d-6df8-44a3-9df3-4b5a84be39ad" &&
      local.app_behavior.origin_request_policy_id == "b689b0a8-53d0-40ab-baf2-68738e2966ac" &&
      local.static_behavior[0].path_pattern == "/static/*" &&
      local.static_behavior[0].cache_policy_id == "658327ea-f89d-4fab-a63d-7e88639e58f6"
    )
    error_message = "Expected disabled app caching and separate public static cache behavior."
  }
}
