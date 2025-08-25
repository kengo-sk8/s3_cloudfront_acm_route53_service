resource "aws_cloudfront_distribution" "static_file_delivery" {
  origin {
    domain_name = "${var.env}-${var.name_prefix}.s3.${var.tokyo_region}.amazonaws.com"
    origin_id   = "${var.env}-${var.name_prefix}"

    # CloudFront からのみ S3 にアクセスさせる為、 Origin Access Identity（OAI）を設定
    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.oai.cloudfront_access_identity_path
    }
  }

  enabled             = true
  is_ipv6_enabled     = true
  default_root_object = "html/index.html"

  aliases = [
    "${local.app_hostname}.${var.zone_name}"
  ]

  default_cache_behavior {
    target_origin_id       = "${var.env}-${var.name_prefix}"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    default_ttl            = 0
    max_ttl                = 0
    min_ttl                = 0

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    function_association {
      event_type   = "viewer-request"
      function_arn = aws_cloudfront_function.rewrite_root.arn
    }
  }

  # 独自ドメインを使用する為の設定
  viewer_certificate {
    acm_certificate_arn      = var.acm_certificate_virginia_test_com_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  custom_error_response {
    error_code            = 404
    response_code         = 200
    response_page_path    = "/html/index.html"
    error_caching_min_ttl = 0
  }
  custom_error_response {
    error_code            = 403
    response_code         = 200
    response_page_path    = "/html/index.html"
    error_caching_min_ttl = 0
  }
}

# CloudFront 経由でのみ S3 にアクセスさせるための特別なユーザー(OAI)
resource "aws_cloudfront_origin_access_identity" "oai" {
  comment = "CloudFront 経由のみで S3 にアクセスさせるための識別子(ユーザー)"
}

# CloudFront Function
resource "aws_cloudfront_function" "rewrite_root" {
  name    = "${var.env}-${var.name_prefix}-cloudfront-function"
  runtime = "cloudfront-js-2.0"
  code    = file("${path.module}/files/rewrite_root.js")
}
