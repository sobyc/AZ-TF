variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_gateway_name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "sku_name" {
  description = "SKU name"
  type        = string
  default     = "Standard_v2"
}

variable "sku_tier" {
  description = "SKU tier"
  type        = string
  default     = "Standard_v2"
}

variable "capacity" {
  description = "Capacity"
  type        = number
  default     = 2
}

variable "subnet_id" {
  description = "Subnet ID for the Application Gateway"
  type        = string
}

variable "public_ip_id" {
  description = "Public IP ID for the Application Gateway"
  type        = string
}

variable "backend_address_pool_addresses" {
  description = "Backend address pool addresses"
  type        = list(string)
  default     = []
}

variable "enable_http2" {
  description = "Enable HTTP/2 protocol"
  type        = bool
  default     = true
}

variable "enable_waf" {
  description = "Enable Web Application Firewall"
  type        = bool
  default     = false
}

variable "waf_mode" {
  description = "WAF mode (Detection or Prevention)"
  type        = string
  default     = "Detection"
}

variable "enable_autoscaling" {
  description = "Enable autoscaling for Application Gateway"
  type        = bool
  default     = false
}

variable "autoscale_min_capacity" {
  description = "Minimum autoscale capacity"
  type        = number
  default     = 1
}

variable "autoscale_max_capacity" {
  description = "Maximum autoscale capacity"
  type        = number
  default     = 10
}

variable "enable_ssl_policy" {
  description = "Enable custom SSL policy"
  type        = bool
  default     = false
}

variable "ssl_min_version" {
  description = "Minimum SSL/TLS version"
  type        = string
  default     = "TLSv1_2"
}

variable "enable_request_routing_rules" {
  description = "Enable request routing rules configuration"
  type        = bool
  default     = true
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
