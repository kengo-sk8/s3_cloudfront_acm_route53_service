# 共通
variable "env" { type = string }
variable "name_prefix" { type = string }

# CloudFrontのドメイン名とホストゾーンID
variable "cloudfront_static_file_delivery_domain_name" { type = string }
variable "cloudfront_static_file_delivery_hosted_zone_id" { type = string }

# ゾーンID
variable "zone_id" { type = string }

# APP サブドメイン名
variable "app_subdomain_name" { type = string }

locals {
  # prod のときは空、それ以外は ".${var.env}"
  env_suffix = var.env == "prd" ? "" : ".${var.env}"
  app_hostname = "${var.app_subdomain_name}${local.env_suffix}"
}