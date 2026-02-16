terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.32.1"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  cloudfront_origin_domain = "${var.s3_bucket_name}.s3.${var.aws_region}.amazonaws.com"
}

resource "aws_cloudfront_distribution" "s3mrmyhuang" {
  enabled         = true
  is_ipv6_enabled = true
  comment         = ""
  price_class     = "PriceClass_All"
  http_version    = "http2"

  origin {
    domain_name = local.cloudfront_origin_domain
    origin_id   = local.cloudfront_origin_domain

    connection_attempts = 3
    connection_timeout  = 10

    s3_origin_config {
      origin_access_identity = ""
    }
  }

  default_cache_behavior {
    target_origin_id           = local.cloudfront_origin_domain
    viewer_protocol_policy     = "allow-all"
    allowed_methods            = ["GET", "HEAD", "OPTIONS"]
    cached_methods             = ["GET", "HEAD"]
    compress                   = true
    smooth_streaming           = false
    cache_policy_id            = "4c04afaf-71c8-42b3-8059-3b4f85d9be23"
    origin_request_policy_id   = "88a5eaf4-2fd4-4709-b370-b4c650ea3fcf"
    response_headers_policy_id = "5cc3b908-e619-4b99-88e5-2cf7f45965bd"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
