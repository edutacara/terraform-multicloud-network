provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "../../modules/aws-vpc"

  name               = "demo"
  cidr_block         = "10.10.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b"]
  enable_nat_gateway = true

  tags = {
    Project   = "terraform-multicloud-network"
    ManagedBy = "terraform"
  }
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}
