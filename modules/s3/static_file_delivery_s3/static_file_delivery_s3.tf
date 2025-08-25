# S3バケットの作成
resource "aws_s3_bucket" "static_file_delivery" {
  bucket        = "${var.env}-${var.name_prefix}"
}

# 静的ウェブサイトホスティングの設定
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.static_file_delivery.id

  index_document {
    suffix = "index.html"
  }
}

# CORSの設定
resource "aws_s3_bucket_cors_configuration" "static_file_delivery_cors" {
  bucket = aws_s3_bucket.static_file_delivery.id

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET"]
    allowed_origins = ["*"]
    expose_headers  = ["ETag"]
    max_age_seconds = 3000
  }
}

# index.html をアップロード(ループ処理にて、files/html 配下の全てのファイルをアップロード)
resource "aws_s3_object" "html_files" {
  for_each               = local.html_map
  bucket                 = aws_s3_bucket.static_file_delivery.id
  key                    = "html/${each.key}"
  source                 = each.value
  source_hash            = filemd5(each.value)
  content_type           = "text/html"
  server_side_encryption = "AES256"
}

# CloudFront の OAI（Origin Access Identity）のみが S3 にアクセスできるようにするポリシーを作成
data "aws_iam_policy_document" "allow_cloudfront" {
  statement {
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [var.origin_access_identity_iam_arn]
    }
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.static_file_delivery.arn}/*"]
  }
}

# aws_iam_policy_documentで構築したポリシーをS3バケットに適用する
resource "aws_s3_bucket_policy" "only_cloudfront" {
  bucket = aws_s3_bucket.static_file_delivery.id
  policy = data.aws_iam_policy_document.allow_cloudfront.json
}
