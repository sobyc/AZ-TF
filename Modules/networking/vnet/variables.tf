variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "Address space for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "dns_servers" {
  description = "DNS servers for the VNet"
  type        = list(string)
  default     = []
}

variable "bgp_community" {
  description = "BGP community for the VNet"
  type        = string
  default     = null
}

variable "edge_zone" {
  description = "Edge zone for the VNet"
  type        = string
  default     = null
}

variable "flow_timeout_in_minutes" {
  description = "Flow timeout in minutes"
  type        = number
  default     = 4
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
