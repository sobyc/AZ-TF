variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "firewall_name" {
  description = "Name of the Azure Firewall"
  type        = string
}

variable "public_ip_name" {
  description = "Name of the public IP for firewall"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet for firewall deployment (must be AzureFirewallSubnet)"
  type        = string
}

variable "firewall_policy_id" {
  description = "ID of the firewall policy (optional)"
  type        = string
  default     = null
}

variable "firewall_sku" {
  description = "Firewall SKU (Standard or Premium)"
  type        = string
  default     = "Standard"
}

variable "firewall_tier" {
  description = "Firewall tier (Standard or Premium)"
  type        = string
  default     = "Standard"
}

variable "enable_dns_proxy" {
  description = "Enable DNS proxy on firewall"
  type        = bool
  default     = false
}

variable "dns_servers" {
  description = "Custom DNS servers for firewall"
  type        = list(string)
  default     = []
}

variable "enable_threat_intel_mode" {
  description = "Enable threat intelligence mode"
  type        = bool
  default     = false
}

variable "private_ip_ranges" {
  description = "List of private IP ranges for SNAT"
  type        = list(string)
  default     = []
}

variable "enable_diagnostics" {
  description = "Enable diagnostic settings"
  type        = bool
  default     = false
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
