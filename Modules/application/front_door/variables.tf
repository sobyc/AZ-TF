variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "front_door_name" {
  description = "Name of the Front Door"
  type        = string
}

variable "sku_name" {
  description = "SKU name"
  type        = string
  default     = "Standard_AzureFrontDoor"
  validation {
    condition     = contains(["Standard_AzureFrontDoor", "Premium_AzureFrontDoor"], var.sku_name)
    error_message = "SKU must be Standard_AzureFrontDoor or Premium_AzureFrontDoor."
  }
}

variable "backend_hosts" {
  description = "Backend hosts for routing"
  type = list(object({
    hostname = string
  }))
  default = []
}

variable "certificate_name_check_enabled" {
  description = "Enable certificate name check for origins"
  type        = bool
  default     = true
}

variable "http_port" {
  description = "HTTP port for backends"
  type        = number
  default     = 80
}

variable "https_port" {
  description = "HTTPS port for backends"
  type        = number
  default     = 443
}

variable "health_probes_enabled" {
  description = "Enable health probes for origins"
  type        = bool
  default     = true
}

variable "session_affinity_enabled" {
  description = "Enable session affinity in load balancing"
  type        = bool
  default     = false
}

variable "additional_latency_milliseconds" {
  description = "Additional latency in milliseconds for load balancing"
  type        = number
  default     = 0
}

variable "sample_size" {
  description = "Number of samples for load balancing"
  type        = number
  default     = 4
}

variable "successful_samples_required" {
  description = "Number of successful samples required"
  type        = number
  default     = 3
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
