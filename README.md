# Automated GCP Web Infrastructure using Terraform

## Project Overview

This project demonstrates automated provisioning of Google Cloud Platform (GCP) infrastructure using Terraform as an Infrastructure as Code (IaC) tool.

It includes the creation of a custom VPC network, subnet, firewall rules, and a Compute Engine virtual machine with automated Nginx web server installation.

## Architecture Components

### VPC Network
- Custom VPC: `demo-vpc-network`
- Automatic subnet creation disabled.

### Custom Subnet
- Name: `demo-web-subnet`
- CIDR: `10.0.1.0/24`
- Region: `us-central1`

### Firewall Rules
- HTTP: TCP port 80
- SSH: TCP port 22

### Compute Engine
- Machine type: `e2-micro`
- Operating System: Debian 12
- Zone: `us-central1-a`

### Web Server
- Nginx installation using Terraform startup script.
- Automated deployment of a custom welcome page.
- External IP access for web testing.

## Technologies Used

- Google Cloud Platform
- Terraform
- HCL
- Compute Engine
- VPC Networking
- Linux (Debian 12)
- Nginx

## Project Structure

```text
gcp-web-infrastructure/
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
├── .terraform.lock.hcl
├── README.md
└── screenshots/
```

## Deployment Steps

1. Configure Google Cloud authentication.
2. Initialize Terraform:

   `terraform init`

3. Review the deployment plan:

   `terraform plan`

4. Deploy the infrastructure:

   `terraform apply`

5. Retrieve the public IP using Terraform outputs.

## Project Screenshots

Screenshots documenting the configuration, deployment, and verification process are available in the `screenshots/` directory.

## Key Learning Outcomes

- Infrastructure as Code using Terraform.
- Custom VPC and subnet configuration.
- Firewall rule management.
- Compute Engine deployment.
- Linux server automation using startup scripts.
- Cloud infrastructure documentation.

## Project Purpose

This project demonstrates practical experience in cloud infrastructure provisioning, network configuration, and deployment automation using Google Cloud Platform and Terraform.
