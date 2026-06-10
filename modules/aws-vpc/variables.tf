variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block of the VPC (subnets are carved from it with cidrsubnet)"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones to spread subnets across (one public and one private subnet per AZ)"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Create a NAT gateway so private subnets can reach the internet"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}
