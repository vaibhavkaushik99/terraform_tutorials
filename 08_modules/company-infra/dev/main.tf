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

# Compute VM
module "testing_vm" {
  source          = "../modules/compute"
  vm_name         = var.vm_name
  credential_file = var.credential_file
  region          = var.region
  project         = var.project
}

# GKE - Cluster & Node Pool
module "testing_gke" {
  source             = "../modules/gke"
  region             = var.region
  gke_cluster_name   = var.gke_cluster_name
  gke_node_pool_name = var.gke_node_pool_name
  credential_file    = var.credential_file
  project            = var.project
}

# Networking - CloudRouter & CloudNAT
module "testing_network" {
  source            = "../modules/network"
  region            = var.region
  credential_file   = var.credential_file
  project           = var.project
  cloud_nat_name    = var.cloud_nat_name
  cloud_router_name = var.cloud_router_name
}

# Storage - GCS
module "testing_gcs" {
  source = "../modules/storage"
  region            = var.region
  credential_file   = var.credential_file
  project           = var.project
  gcs_bucket_name = var.gcs_bucket_name
}