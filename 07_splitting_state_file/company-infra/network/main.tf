terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.51.0"
    }
  }
}

# Using Variables
provider "google" {
  credentials = file(var.credential_file)
  project     = var.project
  region      = var.region
  zone        = var.zone
}

# CloudNAT Configuration

# CloudRouter
resource "google_compute_router" "router" {
  name    = var.cloud_router_name
  project = "winter-alliance-426614-v2"
  region  = "us-east1"
  network = "default"
}

# CloudNAT
resource "google_compute_router_nat" "nat" {
  name                               = var.cloud_nat_name
  router                             = google_compute_router.router.name
  project                            = "winter-alliance-426614-v2"
  region                             = "us-east1"
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  # Added the dependency on cloudRouter - Resource Meta-argument
  depends_on = [google_compute_router.router]

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}