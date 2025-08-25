variable "env" { type = string }
variable "name_prefix" { type = string }
variable "zone_id" { type = string }
variable "zone_name" { type = string }

# prd のときは空、それ以外は ".${var.env}"
locals {
  env_suffix = var.env == "prd" ? "" : ".${var.env}"
  hostname   = "*${local.env_suffix}.${var.zone_name}"
}