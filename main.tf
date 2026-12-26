terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0, < 7.0"
    }
  }

  backend "gcs" {
    bucket = "neha-tfstate-vm-bucket-cicd"
    prefix = "terraform/vm-bucket"
  }
}

provider "google" {
  project = "reliable-vector-511307-h6"
  region  = "asia-south1"
}