variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

variable "app_service_name" {
  description = "Name of the App Service"
  type        = string
}

variable "os_type" {
  description = "Operating system type"
  type        = string
  default     = "Linux"
  validation {
    condition     = contains(["Linux", "Windows"], var.os_type)
    error_message = "OS type must be Linux or Windows."
  }
}

variable "sku_name" {
  description = "SKU name"
  type        = string
  default     = "B1"
}

variable "docker_image_name" {
  description = "Docker image name"
  type        = string
  default     = ""
}

variable "docker_registry_url" {
  description = "Docker registry URL"
  type        = string
  default     = ""
}

variable "app_settings" {
  description = "Application settings"
  type        = map(string)
  default     = {}
}

variable "connection_strings" {
  description = "Connection strings"
  type = list(object({
    name  = string
    value = string
    type  = string
  }))
  default = []
}

variable "https_only" {
  description = "Enforce HTTPS only"
  type        = bool
  default     = true
}

variable "minimum_tls_version" {
  description = "Minimum TLS version"
  type        = string
  default     = "1.2"
}

variable "ftps_state" {
  description = "FTPS state (Disabled, FtpsOnly, AllAllowed)"
  type        = string
  default     = "Disabled"
}

variable "always_on" {
  description = "Keep app always on"
  type        = bool
  default     = true
}

variable "number_of_workers" {
  description = "Number of workers (null for auto-scaling)"
  type        = number
  default     = null
}

variable "enable_managed_identity" {
  description = "Enable managed identity for the app service"
  type        = bool
  default     = true
}

variable "docker_registry_username" {
  description = "Docker registry username"
  type        = string
  default     = ""
  sensitive   = true
}

variable "docker_registry_password" {
  description = "Docker registry password"
  type        = string
  default     = ""
  sensitive   = true
}

variable "startup_command" {
  description = "Startup command for container"
  type        = string
  default     = ""
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
