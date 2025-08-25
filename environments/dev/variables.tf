# 現在のAWSアカウント情報を取得する
data "aws_caller_identity" "current" {}
locals {
  aws_account_id = data.aws_caller_identity.current.account_id
}

# 共通
locals {
  env          = "dev"
  name_prefix  = "static-file-delivery-system"
  tokyo_region = "ap-northeast-1"
}

# Route53 ゾーン情報を取得
data "aws_route53_zone" "host_zone" {
  name = "matsuno-test.com"
}
locals {
  zone_id   = data.aws_route53_zone.host_zone.zone_id
  zone_name = data.aws_route53_zone.host_zone.name

  # サブドメイン名
  app_subdomain_name = "app" 
}