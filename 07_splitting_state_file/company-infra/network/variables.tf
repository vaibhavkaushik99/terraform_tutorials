variable "credential_file" {

}

variable "project" {
  description = "GCP Project"
  type        = string

  validation {
    condition = contains(["winter-alliance-426614-v2"], var.project)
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

variable "cloud_router_name" {
  description = "CloudRouter Name"
  type        = string
}

variable "cloud_nat_name" {
  description = "CloudNAT Name"
  type        = string
}