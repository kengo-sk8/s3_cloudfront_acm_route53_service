# S3(tfvars_management)
module "s3" {
  source = "../../modules/s3/tfstate_management"

  env         = local.env
  name_prefix = local.name_prefix
}

# DynamoDB
module "dynamodb" {
  source = "../../modules/dynamodb"

  env         = local.env
  name_prefix = local.name_prefix
}


# S3
module "static_file_delivery_s3" {
  source = "../../modules/s3/static_file_delivery_s3"

  env         = local.env
  name_prefix = local.name_prefix

  # cloudfront
  origin_access_identity_iam_arn = module.cloudfront.origin_access_identity_iam_arn
}

# ACM
module "acm" {
  source = "../../modules/acm"

  env         = local.env
  name_prefix = local.name_prefix

  # ゾーンID、ゾーン名
  zone_id   = local.zone_id
  zone_name = local.zone_name
}

# Route53
module "route53" {
  source = "../../modules/route53"

  env         = local.env
  name_prefix = local.name_prefix

  # cloudfront関連
  cloudfront_static_file_delivery_domain_name   = module.cloudfront.cloudfront_static_file_delivery_domain_name
  cloudfront_static_file_delivery_hosted_zone_id = module.cloudfront.cloudfront_static_file_delivery_hosted_zone_id

  # サブドメイン名
  app_subdomain_name = local.app_subdomain_name

  # ゾーンID
  zone_id = local.zone_id
}

# CloudFront
module "cloudfront" {
  source = "../../modules/cloudfront"

  env         = local.env
  name_prefix = local.name_prefix
  tokyo_region = local.tokyo_region

  # ACM関連
  acm_certificate_virginia_test_com_arn = module.acm.acm_certificate_virginia_test_com_arn

  # S3関連
  static_file_delivery_website_domain = module.static_file_delivery_s3.static_file_delivery_website_domain

  # サブドメイン名
  app_subdomain_name = local.app_subdomain_name

  # ゾーン名
  zone_name = local.zone_name
}