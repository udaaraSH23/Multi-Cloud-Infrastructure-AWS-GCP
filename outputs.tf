output "aws_ec2_public_ip" {
  description = "The public IP address of the AWS EC2 instance."
  value       = aws_instance.server_1_ec2.public_ip
}

output "aws_ec2_ssh_command" {
  description = "SSH command to connect to the AWS EC2 instance (assuming your private key is in the default path)."
  value       = "ssh -i ~/.ssh/id_ed25519.pub ${var.ssh_username}@${aws_instance.server_1_ec2.public_ip}"
  sensitive   = true
}

output "gcp_vm_public_ip" {
  description = "The public IP address of the GCP VM instance."
  value       = google_compute_instance.server_2_gcp_vm.network_interface[0].access_config[0].nat_ip
}

output "gcp_vm_ssh_command" {
  description = "SSH command to connect to the GCP VM instance (using the injected username and key)."
  value       = "ssh -i ~/.ssh/id_ed25519.pub ${var.ssh_username}@${google_compute_instance.server_2_gcp_vm.network_interface[0].access_config[0].nat_ip}"
  sensitive   = true
}