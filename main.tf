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

resource "google_compute_instance" "vm" {
  name         = "vm-terraform"
  machine_type = "e2-micro"
  zone         = "asia-south1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}

resource "google_storage_bucket" "app_bucket" {
  name                        = "neha-app-bucket-vm-bucket-cicd"
  location                    = "ASIA-SOUTH1"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = true
}

output "vm_name" {
  value = google_compute_instance.vm.name
}

output "app_bucket_name" {
  value = google_storage_bucket.app_bucket.name
}