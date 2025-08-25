variable "env" { type = string }
variable "name_prefix" { type = string }

# cloudfront
variable "origin_access_identity_iam_arn" { type = string }

locals {
  html_root = "${path.module}/files/html"
  html_files = fileset("${path.module}/files/html", "**")
  html_map = { for f in local.html_files : f => "${local.html_root}/${f}" }
}