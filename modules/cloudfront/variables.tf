# 共通
variable "env" { type = string }
variable "name_prefix" { type = string }
variable "tokyo_region" { type = string }

# ACM 証明書のARN
variable "acm_certificate_virginia_test_com_arn" { type = string}

# S3関連
variable "static_file_delivery_website_domain" { type = string }

# APP サブドメイン名
variable "app_subdomain_name" { type = string }

# ゾーン名
variable "zone_name" { type = string }

locals {
  # prd のときは空、それ以外は ".${var.env}"
  env_suffix = var.env == "prd" ? "" : ".${var.env}"
  app_hostname = "${var.app_subdomain_name}${local.env_suffix}"
}