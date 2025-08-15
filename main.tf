terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.48.0"
    }
  }
}

provider "google" {
  project = var.project
  region  = var.region
  zone    = var.zone
}


resource "google_compute_instance" "vm_instance" {
  name         = "mc-vpn-server"
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["wg", "mc"]

  can_ip_forward = true

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.disk_size
      type  = var.image_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.self_link
    # 外部からのアクセスを許可する
    access_config {}
    network_ip = "10.0.0.2"
  }

  scheduling {
    preemptible        = true
    provisioning_model = "SPOT"
    automatic_restart  = false
  }
}
