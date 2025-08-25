output "static_file_delivery_website_domain" {
  description = "S3 静的ウェブサイトホスティング用ドメイン名"
  value       = aws_s3_bucket_website_configuration.website.website_domain
}