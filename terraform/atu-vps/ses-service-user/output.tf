output "iam_user_name" {
  description = "Name of the IAM user"
  value       = aws_iam_user.ses_service_user.name
}

output "iam_user_arn" {
  description = "ARN of the IAM user"
  value       = aws_iam_user.ses_service_user.arn
}

output "access_key_id" {
  description = "Access key ID for the service user"
  value       = aws_iam_access_key.ses_service_user_key.id
  sensitive   = true
}

output "secret_access_key" {
  description = "Secret access key for the service user"
  value       = aws_iam_access_key.ses_service_user_key.secret
  sensitive   = true
}

output "smtp_username" {
  description = "SMTP username (same as access key ID)"
  value       = aws_iam_access_key.ses_service_user_key.id
  sensitive   = true
}

output "smtp_password" {
  description = "SMTP password"
  value       = aws_iam_access_key.ses_service_user_key.ses_smtp_password_v4
  sensitive   = true
}

output "smtp_host" {
  description = "SMTP server address"
  value       = "email-smtp.${data.aws_region.current.region}.amazonaws.com"
}

output "smtp_port" {
  description = "SMTP port"
  value       = "587 for STARTTLS or 465 for TLS"
}
