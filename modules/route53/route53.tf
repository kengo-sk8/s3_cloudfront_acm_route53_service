resource "aws_route53_record" "cloudfront_alias" {
  zone_id = var.zone_id
  name    = local.app_hostname
  type    = "A"

  alias {
    name                   = var.cloudfront_static_file_delivery_domain_name
    zone_id                = var.cloudfront_static_file_delivery_hosted_zone_id
    evaluate_target_health = false
  }
}
