provider "google" {
  project = var.project_id
  region  = "southamerica-east1"
}

variable "project_id" {
  description = "GCP project ID"
  type        = string
}

module "vpc" {
  source = "../../modules/gcp-vpc"

  name   = "demo"
  region = "southamerica-east1"

  subnets = {
    app = { cidr = "10.30.0.0/24" }
    db  = { cidr = "10.30.1.0/24" }
  }

  enable_cloud_nat = true
}

output "network_id" {
  value = module.vpc.network_id
}

output "subnet_ids" {
  value = module.vpc.subnet_ids
}
