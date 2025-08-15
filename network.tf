resource "google_compute_network" "vpc_network" {
  name                    = "mc-vpn-server-network"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "mc-vpn-server-subnet"
  region        = var.region
  network       = google_compute_network.vpc_network.id
  ip_cidr_range = "10.0.0.0/24"
}

resource "google_compute_firewall" "allow_wireguard" {
  name          = "allow-wireguard"
  network       = google_compute_network.vpc_network.name
  direction     = "INGRESS"
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["wg"]
  allow {
    protocol = "udp"
    ports    = [var.wg_port]
  }
}

resource "google_compute_firewall" "allow_minecraft" {
  name          = "allow-minecraft"
  network       = google_compute_network.vpc_network.name
  direction     = "INGRESS"
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["mc"]
  allow {
    protocol = "tcp"
    ports    = [var.mc_port]
  }
}
