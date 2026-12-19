# Data source: only reads. Tells us which account we are in.
data "aws_caller_identity" "current" {}

# Random suffix so the bucket name is globally unique.
resource "random_id" "suffix" {
  byte_length = var.suffix_bytes
}

locals {
  bucket_name = "${var.project}-lab01-${random_id.suffix.hex}"
}

resource "aws_s3_bucket" "lab" {
  bucket        = local.bucket_name
  force_destroy = true # LAB ONLY: lets destroy delete a bucket that has files

  tags = merge(var.extra_tags, {
    Name = local.bucket_name
  })
}
