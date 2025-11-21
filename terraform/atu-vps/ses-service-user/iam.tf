resource "aws_iam_user" "ses_service_user" {
  name = local.service_user_name
  path = "/service-accounts/"

  tags = local.tags
}

resource "aws_iam_user_policy" "ses_send_email" {
  name = "${local.service_user_name}-ses-send-email-policy"
  user = aws_iam_user.ses_service_user.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ses:SendEmail",
          "ses:SendRawEmail"
        ]
        Resource = "*"
        Condition = {
          StringLike = {
            "ses:FromAddress" = "*@${local.ses_domain}"
          }
        }
      },
      {
        Effect = "Allow"
        Action = [
          "ses:GetSendQuota",
          "ses:GetSendStatistics"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_access_key" "ses_service_user_key" {
  user = aws_iam_user.ses_service_user.name
}
