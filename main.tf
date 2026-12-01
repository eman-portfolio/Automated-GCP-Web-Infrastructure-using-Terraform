# 1. VPC Network
resource "google_compute_network" "custom_vpc" {
  name = var.vpc_name
  auto_create_subnetworks = false
}

# 2. Custom Subnet
resource "google_compute_subnetwork" "custom_subnet" {
  name = "demo-web-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region = var.region
  network = google_compute_network.custom_vpc.id
}

# 3. Firewall Rule
resource "google_compute_firewall" "allow_web" {
  name ="allow-http-and-ssh"
  network = google_compute_network.custom_vpc.name

  allow {
    protocol = "tcp"
    ports = ["80", "22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# 4. Compute Engine Instance
resource "google_compute_instance" "web_server" {
  name = "tf-web-server-instance"
  machine_type = "e2-micro"
  zone = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = google_compute_network.custom_vpc.id
    subnetwork = google_compute_subnetwork.custom_subnet.id

    access_config {
      # Public IP Allocation
    }
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    echo "<h1>Welcome to My Terraform Infrastructure on GCP!</h1>" > /var/www/html/index.html
    systemctl restart nginx
  EOT
}
