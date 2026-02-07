output "aws_ec2_public_ip" {
  description = "The public IP address of the AWS EC2 instance."
  value       = module.aws.ec2_public_ip
}

output "aws_ec2_ssh_command" {
  description = "SSH command to connect to the AWS EC2 instance."
  value       = "ssh -i ${var.ssh_public_key_path} ${var.ssh_username}@${module.aws.ec2_public_ip}"
  sensitive   = true
}

output "gcp_vm_public_ip" {
  description = "The public IP address of the GCP VM instance."
  value       = module.gcp.gcp_vm_public_ip
}

output "gcp_vm_ssh_command" {
  description = "SSH command to connect to the GCP VM instance."
  value       = "ssh -i ${var.ssh_public_key_path} ${var.ssh_username}@${module.gcp.gcp_vm_public_ip}"
  sensitive   = true
}

output "aws_s3_bucket" {
  value = module.aws.aws_s3_bucket
}

output "aws_dynamodb_table" {
  value = module.aws.dynamodb_table
}

output "gcp_bucket" {
  value = module.gcp.gcp_bucket
}