variable "credential_file" {

}

variable "project" {
  description = "GCP Project"
  type        = string

  validation {
    condition     = contains(["winter-alliance-426614-v2", "sturdy-comfort-426417-n6"], var.project)
    error_message = "Incorrect project name"
  }
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "us-east1-a"
}

variable "vm_name" {
  description = "GCP VM Name"
  type        = string
}

variable "gke_cluster_name" {
  description = "GKE Cluster Name"
  type        = string
}

variable "gke_node_pool_name" {
  description = "GKE Node Pool Name"
  type        = string
}

variable "cloud_router_name" {
  description = "CloudRouter Name"
  type        = string
}

variable "cloud_nat_name" {
  description = "CloudNAT Name"
  type        = string
}

variable "gcs_bucket_name" {
  description = "GCS Bucket Name"
  type        = string
}