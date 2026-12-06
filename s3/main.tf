resource "aws_s3_bucket" "bucket" {
  bucket = var.s3_bucket_name
  acl    = var.s3_bucket_acl

  versioning {
    enabled = var.versioning_enabled
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = var.s3_bucket_encryption
      }
    }
  }

  tags = var.s3_bucket_tags
}

resource "aws_s3_acl" "bucket_acl" {
  bucket = aws_s3_bucket.bucket.id
  acl    = var.s3_bucket_acl
}

resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.bucket.id
  policy = var.s3_bucket_policy
}

resource "aws_s3_bucket_cors_configuration" "cors" {
  bucket = aws_s3_bucket.bucket.id

  cors_rule {
    allowed_headers = var.s3_bucket_cors_allowed_headers
    allowed_methods = var.s3_bucket_cors_allowed_methods
    allowed_origins = var.s3_bucket_cors_allowed_origins
    expose_headers  = var.s3_bucket_cors_expose_headers
    max_age_seconds = var.s3_bucket_cors_max_age_seconds
  }
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket = aws_s3_bucket.bucket.id

  block_public_acls       = var.s3_bucket_block_public_acls
  block_public_policy     = var.s3_bucket_block_public_policy
  ignore_public_acls      = var.s3_bucket_ignore_public_acls
  restrict_public_buckets = var.s3_bucket_restrict_public_buckets
}

resource "aws_s3_bucket_lifecycle_configuration" "lifecycle" {
  count  = var.s3_bucket_lifecycle_enabled ? 1 : 0
  bucket = aws_s3_bucket.bucket.id

  rule {
    id     = "Expire old objects"
    status = "Enabled"

    expiration {
      days = var.s3_bucket_expiration_days
    }

    filter {
      prefix = var.s3_bucket_lifecycle_prefix
    }
  }
}

resource "aws_s3_bucket_logging" "logging" {
  count  = var.s3_bucket_logging_enabled ? 1 : 0
  bucket = aws_s3_bucket.bucket.id

  target_bucket = var.s3_bucket_logging_target_bucket
  target_prefix = var.s3_bucket_logging_target_prefix
}

resource "aws_s3_bucket_website_configuration" "website" {
  count  = var.s3_bucket_website_enabled ? 1 : 0
  bucket = aws_s3_bucket.bucket.id

  index_document {
    suffix = var.s3_bucket_website_index_document
  }

  error_document {
    key = var.s3_bucket_website_error_document
  }
}

resource "aws_s3_bucket_ownership_controls" "ownership_controls" {
  count  = var.s3_bucket_ownership_controls_enabled ? 1 : 0
  bucket = aws_s3_bucket.bucket.id

  rule {
    object_ownership = var.s3_bucket_object_ownership
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = var.s3_bucket_versioning_status
  }
}