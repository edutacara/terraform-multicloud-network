provider "oci" {
  region = "sa-saopaulo-1"
}

variable "compartment_id" {
  description = "OCID of the target compartment"
  type        = string
}

module "vcn" {
  source = "../../modules/oci-vcn"

  compartment_id   = var.compartment_id
  name             = "demo"
  dns_label        = "demo"
  cidr_block       = "10.20.0.0/16"
  allowed_ssh_cidr = "0.0.0.0/0" # restrict to your IP in real use

  freeform_tags = {
    Project   = "terraform-multicloud-network"
    ManagedBy = "terraform"
  }
}

output "vcn_id" {
  value = module.vcn.vcn_id
}
