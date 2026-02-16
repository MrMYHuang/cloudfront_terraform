variable "aws_region" {
  description = "AWS region used to build the S3 origin domain name."
  type        = string
  default     = "ap-northeast-1"
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket used as CloudFront origin."
  type        = string
}
