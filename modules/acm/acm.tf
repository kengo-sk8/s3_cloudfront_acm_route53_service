terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.9.0"
    }
  }
}

provider "aws" {
  alias  = "virginia"
  region = "us-east-1"
}

# ACM 証明書を発行
resource "aws_acm_certificate" "virginia_test_com" {
  provider          = aws.virginia
  domain_name       = local.hostname
  validation_method = "DNS"
}

# DNSの検証
resource "aws_acm_certificate_validation" "virginia_test_com" {
  provider        = aws.virginia
  certificate_arn = aws_acm_certificate.virginia_test_com.arn
  validation_record_fqdns = [
    for record in aws_route53_record.virginia_test_com : record.fqdn
  ]
}

# Route53 に DNS 検証レコードを登録する
resource "aws_route53_record" "virginia_test_com" {
  for_each = {
    for dvo in aws_acm_certificate.virginia_test_com.domain_validation_options :
    dvo.domain_name => dvo
  }

  zone_id = var.zone_id
  name    = each.value.resource_record_name
  type    = each.value.resource_record_type
  ttl     = 60
  records = [each.value.resource_record_value]
}