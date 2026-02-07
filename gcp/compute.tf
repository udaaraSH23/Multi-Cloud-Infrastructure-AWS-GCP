# Find the latest Ubuntu 22.04 LTS image
data "google_compute_image" "ubuntu_2204" {
  family  = "ubuntu-2204-lts"
  project = "ubuntu-os-cloud"
}

# 1. Firewall Rule to Allow SSH (Port 22)
resource "google_compute_firewall" "ssh_firewall" {
  name    = "allow-ssh-for-vm"
  network = "default" # Assumes 'default' network exists

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["allow-ssh"]
}

# 2. Create VM (Ubuntu) and inject SSH key via instance metadata
resource "google_compute_instance" "server_2_gcp_vm" {
  name         = "server-2-gcp-vm"
  machine_type = "e2-micro"
  zone         = var.gcp_zone
  tags         = ["allow-ssh"] # Links to the firewall rule

  boot_disk {
    initialize_params {
      image = data.google_compute_image.ubuntu_2204.self_link
    }
  }

  network_interface {
    network = "default" # Assumes 'default' network exists
    access_config {
      # This block ensures a public IP address is assigned
    }
  }

  # 3. Add SSH Key to VM Metadata
  metadata = {
    # Format: <user>:<key_type> <key_value> <user>
    ssh-keys = "${var.ssh_username}:${file(var.ssh_public_key_path)} ${var.ssh_username}"
  }
}
