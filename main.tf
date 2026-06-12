terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "ml-engineering-divine26"
  region  = "us-central1"
}

# Create a storage bucket for ML data
resource "google_storage_bucket" "ml_data" {
  name          = "ml-data-divine26"
  location      = "US"
  force_destroy = true
}

# Create a storage bucket for ML models
resource "google_storage_bucket" "ml_models" {
  name          = "ml-models-divine26"
  location      = "US"
  force_destroy = true
}