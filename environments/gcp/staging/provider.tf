# GCP Development Environment - Provider Configuration

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  # Uncomment for remote state
  # backend "gcs" {
  #   bucket = "your-terraform-state-bucket"
  #   prefix = "gcp/dev"
  # }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
