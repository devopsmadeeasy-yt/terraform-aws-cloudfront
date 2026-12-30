module "cloudfront" {
  source  = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.0"

  enabled                = true
  origin                 = local.origin
  default_cache_behavior = local.app_behavior
  ordered_cache_behavior = local.static_behavior
  viewer_certificate     = { cloudfront_default_certificate = true }
  retain_on_delete       = false
}
