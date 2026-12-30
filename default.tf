locals {
  app_behavior = {
    target_origin_id         = "app"
    viewer_protocol_policy   = "redirect-to-https"
    allowed_methods          = ["GET", "HEAD", "OPTIONS"]
    cached_methods           = ["GET", "HEAD"]
    cache_policy_id          = local.no_cache
    origin_request_policy_id = local.forward_request
    use_forwarded_values     = false
  }
}
