resource "aws_iam_user" "developer" {
  name = "${var.env}-dev-user"
}

resource "aws_iam_policy" "s3_rw" {
  name        = "${var.env}-S3ReadWrite"
  description = "Allow full S3 access for demo"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect   = "Allow"
      Action   = "s3:*"
      Resource = "*"
    }]
  })
}

resource "aws_iam_user_policy_attachment" "attach_user" {
  user       = aws_iam_user.developer.name
  policy_arn = aws_iam_policy.s3_rw.arn
}

resource "aws_iam_role" "ec2_role" {
  name = "${var.env}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })
}
