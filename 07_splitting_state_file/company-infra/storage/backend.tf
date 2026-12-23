terraform {

  # Configuring remote backend on GCS
  # Make sure this bucket exists before-hand
  # Initialise the remote backend using: terraform init -migrate-state
  backend "gcs" {
    bucket = "company-terraform-state-bucket"
    prefix = "storage/"
  }
}