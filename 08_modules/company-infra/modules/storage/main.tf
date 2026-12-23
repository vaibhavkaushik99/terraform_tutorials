# GCS Bucket
resource "google_storage_bucket" "bucket" {
  name          = var.gcs_bucket_name
  location      = "us-east1"
  storage_class = "STANDARD"

  uniform_bucket_level_access = true

  public_access_prevention = "enforced"

  versioning {
    enabled = true
  }

  force_destroy = false
}