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

# GKE Cluster - Zonal cluster
resource "google_container_cluster" "gke_test_cluster" {
  name               = var.gke_cluster_name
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
  name       = var.gke_node_pool_name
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