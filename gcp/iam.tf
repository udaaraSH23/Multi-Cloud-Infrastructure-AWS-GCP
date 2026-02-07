resource "google_service_account" "backup" {
  account_id   = "${var.env}-backup-service"
  display_name = "Backup Service Account"
}

resource "google_project_iam_member" "storage_admin" {
  project = var.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.backup.email}"
}
