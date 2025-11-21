resource "aws_s3_bucket" "cloudnative_pg" {
  bucket = local.cloudnative_pg_bucket_name
  tags   = local.tags
}

resource "aws_s3_bucket_public_access_block" "cloudnative_pg" {
  bucket                  = aws_s3_bucket.cloudnative_pg.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudnative_pg_encryption" {
  bucket = aws_s3_bucket.cloudnative_pg.bucket
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "cloudnative_pg" {
  bucket = aws_s3_bucket.cloudnative_pg.bucket
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "cloudnative_pg" {
  bucket = aws_s3_bucket.cloudnative_pg.bucket

  rule {
    id     = "${aws_s3_bucket.cloudnative_pg.bucket}-lifecycle"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 14
    }

    # noncurrent_version_transition {
    #   noncurrent_days = 7
    #   storage_class   = "GLACIER_IR" # Instant Retrieval
    # }

    expiration {
      expired_object_delete_marker = true
    }

    filter {
      prefix = ""
    }
  }
}
