output "web_server_public_ip" {
  value = google_compute_instance.web_server.network_interface[0].access_config[0].nat_ip
  description = "Public IP to access the web application"
}

output "network_name" {
  value = google_compute_network.custom_vpc.name
  description = "VPC Network Name"
}
