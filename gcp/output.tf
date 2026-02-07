output "gcp_bucket" {
  value = google_storage_bucket.backups.name
}

output "gcp_service_account_email" {
  value = google_service_account.backup.email
}
