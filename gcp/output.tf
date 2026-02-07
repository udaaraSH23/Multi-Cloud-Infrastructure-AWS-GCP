output "gcp_bucket" {
  value = google_storage_bucket.backups.name
}

output "gcp_service_account_email" {
  value = google_service_account.backup.email
}

output "gcp_vm_public_ip" {
  description = "The public IP address of the GCP VM instance."
  value       = google_compute_instance.server_2_gcp_vm.network_interface[0].access_config[0].nat_ip
}
