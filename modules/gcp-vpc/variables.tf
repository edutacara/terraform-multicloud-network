variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "region" {
  description = "Region for subnets, Cloud Router and Cloud NAT"
  type        = string
}

variable "subnets" {
  description = "Subnets to create, keyed by name suffix"
  type = map(object({
    cidr = string
  }))
}

variable "enable_cloud_nat" {
  description = "Create a Cloud Router + Cloud NAT so instances without external IPs can reach the internet"
  type        = bool
  default     = true
}

variable "allowed_ssh_source_ranges" {
  description = "Source ranges allowed to SSH. Defaults to Google's IAP range, so SSH works via IAP tunnels without public IPs"
  type        = list(string)
  default     = ["35.235.240.0/20"]
}
