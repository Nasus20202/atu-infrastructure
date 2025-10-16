output "velero_access_key" {
  value     = aws_iam_access_key.velero.id
  sensitive = true
}

output "velero_secret_key" {
  value     = aws_iam_access_key.velero.secret
  sensitive = true
}

output "bucket_name" {
  value = aws_s3_bucket.velero.bucket
}
