terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.51.0"
    }
  }

  # Configuring remote backend on GCS
  # Make sure this bucket exists before-hand
  # Initialise the remote backend using: terraform init -migrate-state
  backend "gcs" {
    bucket = "company-terraform-state-bucket"
    prefix = "terraform/state"
  }
}

provider "google" {
  credentials = file("~/Downloads/winter-alliance-426614-v2-38d5df11c0fb.json")
  project     = "winter-alliance-426614-v2"
  region      = "us-east1"
  zone        = "us-east1-a"
}

# GKE Cluster - Zonal cluster
resource "google_container_cluster" "gke_test_cluster" {
  name               = "testing-cluster"
  location           = "us-east1-a"
  initial_node_count = 1
  ip_allocation_policy {

  }
  private_cluster_config {
    enable_private_nodes   = true
    master_ipv4_cidr_block = "172.30.0.0/28"
  }

  # Destroy prevention - Resource Meta-argument
  lifecycle {
    prevent_destroy = true
  }

}

# Node Pool Configuration
resource "google_container_node_pool" "spot_node_pool" {
  name       = "testing-node-pool"
  cluster    = google_container_cluster.gke_test_cluster.id
  node_count = 1
  node_config {
    spot         = true
    machine_type = "e2-micro"
    disk_size_gb = 20
    disk_type    = "pd-standard"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  # Destroy prevention - Resource Meta-argument
  lifecycle {
    prevent_destroy = true
  }
}

# CloudNAT Configuration

# CloudRouter
resource "google_compute_router" "router" {
  name    = "my-cloud-router"
  project = "winter-alliance-426614-v2"
  region  = "us-east1"
  network = "default"
}

# CloudNAT
resource "google_compute_router_nat" "nat" {
  name                               = "my-cloud-nat"
  router                             = google_compute_router.router.name
  project                            = "winter-alliance-426614-v2"
  region                             = "us-east1"
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  # Added the dependency on cloudRouter - Resource Meta-argument
  depends_on = [ google_compute_router.router ]

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}

# GCS Bucket
resource "google_storage_bucket" "bucket" {
  name          = "dummy-bucket"
  location      = "us-east1"
  storage_class = "STANDARD"

  uniform_bucket_level_access = true

  public_access_prevention = "enforced"

  versioning {
    enabled = true
  }

  force_destroy = false
}

# Standalone VM
resource "google_compute_instance" "vm" {
  name         = "dummy-instance"
  machine_type = "e2-micro"
  zone         = "us-east1-a"

  tags = ["web-server"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 20
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"

    access_config {
      # Assign ephemeral public IP
    }
  }

  metadata = {
    enable-oslogin = "TRUE"
  }

  labels = {
    managed_by = "terraform"
  }

  scheduling {
    automatic_restart   = true
    on_host_maintenance = "MIGRATE"
  }
}