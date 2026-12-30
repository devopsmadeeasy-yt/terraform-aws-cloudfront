locals {
  static_behavior = [{
    path_pattern           = "/static/*"
    target_origin_id       = "app"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = local.public_cache
    use_forwarded_values   = false
  }]
}
