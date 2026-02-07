resource "google_firestore_database" "main" {
  name        = "(default)"
  project     = var.project_id
  location_id = var.gcp_region
  type        = "FIRESTORE_NATIVE"
}
