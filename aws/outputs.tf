output "aws_s3_bucket" {
  value = aws_s3_bucket.logs.bucket
}

output "dynamodb_table" {
  value = aws_dynamodb_table.meta.name
}

output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.server_1_ec2.public_ip
}
