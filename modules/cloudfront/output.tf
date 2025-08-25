output "cloudfront_static_file_delivery_domain_name" {
  description = "CloudFrontのドメイン名"
  value       = aws_cloudfront_distribution.static_file_delivery.domain_name
}

output "cloudfront_static_file_delivery_hosted_zone_id" {
  description = "CloudFrontのHosted Zone ID（Route53 Alias用）"
  value       = aws_cloudfront_distribution.static_file_delivery.hosted_zone_id
}

output "origin_access_identity_iam_arn" {
  description = "CloudFront のオリジンアクセス用の特別なユーザー（OAI）を識別するための IAM ARN（Amazon リソースネーム）"
  value       = aws_cloudfront_origin_access_identity.oai.iam_arn
}