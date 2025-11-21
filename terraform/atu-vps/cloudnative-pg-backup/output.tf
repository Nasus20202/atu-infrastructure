output "cloudnative_pg_access_key" {
  value     = aws_iam_access_key.cloudnative_pg.id
  sensitive = true
}

output "cloudnative_pg_secret_key" {
  value     = aws_iam_access_key.cloudnative_pg.secret
  sensitive = true
}

output "bucket_name" {
  value = aws_s3_bucket.cloudnative_pg.bucket
}
