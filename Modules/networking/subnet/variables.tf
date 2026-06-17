variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "service_endpoints" {
  description = "Service endpoints to enable"
  type        = list(string)
  default     = []
}

variable "private_endpoint_network_policies_enabled" {
  description = "Enable private endpoint network policies on subnet"
  type        = bool
  default     = true
}

variable "private_link_service_network_policies_enabled" {
  description = "Enable private link service network policies on subnet"
  type        = bool
  default     = true
}

variable "default_outbound_access_enabled" {
  description = "Enable default outbound access from subnet"
  type        = bool
  default     = true
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
