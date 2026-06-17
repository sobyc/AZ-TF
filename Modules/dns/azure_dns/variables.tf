variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "zone_name" {
  description = "Name of the DNS zone"
  type        = string
}

variable "dns_records" {
  description = "DNS records to create"
  type = list(object({
    name    = string
    type    = string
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
