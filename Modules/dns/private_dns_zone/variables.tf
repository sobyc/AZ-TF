variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "zone_name" {
  description = "Name of the Private DNS zone"
  type        = string
}

variable "virtual_network_id" {
  description = "Virtual network ID for zone linking"
  type        = string
  default     = ""
}

variable "dns_a_records" {
  description = "A records to create"
  type = list(object({
    name    = string
    ttl     = number
    records = list(string)
  }))
  default = []
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
