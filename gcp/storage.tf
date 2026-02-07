resource "random_id" "rand" {
  byte_length = 4
}


resource "google_storage_bucket" "backups" {
  name          = "${var.env}-backups-${random_id.rand.hex}"
  location      = var.gcp_region
  force_destroy = true

  versioning {
    enabled = true
  }
}
