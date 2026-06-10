variable "compartment_id" {
  description = "OCID of the compartment where the VCN is created"
  type        = string
}

variable "name" {
  description = "Display-name prefix for all resources"
  type        = string
}

variable "dns_label" {
  description = "DNS label of the VCN (letters and digits only, max 15 chars)"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block of the VCN (public/private subnets are carved from it)"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to reach the public subnet on TCP/22"
  type        = string
  default     = "0.0.0.0/0"
}

variable "freeform_tags" {
  description = "Freeform tags applied to every resource"
  type        = map(string)
  default     = {}
}
