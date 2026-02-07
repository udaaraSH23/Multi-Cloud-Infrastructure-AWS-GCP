output "aws_s3_bucket" {
  value = aws_s3_bucket.logs.bucket
}

output "dynamodb_table" {
  value = aws_dynamodb_table.meta.name
}
