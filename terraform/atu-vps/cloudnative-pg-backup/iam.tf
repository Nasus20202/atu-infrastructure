resource "aws_iam_user" "cloudnative_pg" {
  name = "${aws_s3_bucket.cloudnative_pg.bucket}-user"
  tags = local.tags
}

resource "aws_iam_access_key" "cloudnative_pg" {
  user = aws_iam_user.cloudnative_pg.name
}

resource "aws_iam_user_policy" "cloudnative_pg_policy" {
  name = "${aws_iam_user.cloudnative_pg.name}-policy"
  user = aws_iam_user.cloudnative_pg.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ],
        Resource = [
          aws_s3_bucket.cloudnative_pg.arn,
          "${aws_s3_bucket.cloudnative_pg.arn}/*"
        ]
      }
    ]
  })
}

