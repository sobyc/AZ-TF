variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "load_balancer_name" {
  description = "Name of the load balancer"
  type        = string
}

variable "sku" {
  description = "Load balancer SKU"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard"], var.sku)
    error_message = "SKU must be Basic or Standard."
  }
}

variable "frontend_ip_configuration" {
  description = "Frontend IP configuration"
  type = object({
    name                          = string
    public_ip_address_id          = optional(string)
    subnet_id                     = optional(string)
    private_ip_address            = optional(string)
    private_ip_address_allocation = optional(string, "Dynamic")
  })
  default = null
}

variable "enable_floating_ip" {
  description = "Enable floating IP for backend pool"
  type        = bool
  default     = false
}

variable "enable_tcp_reset" {
  description = "Enable TCP reset on idle timeout"
  type        = bool
  default     = false
}

variable "idle_timeout_in_minutes" {
  description = "Idle timeout in minutes"
  type        = number
  default     = 4
}

variable "enable_outbound_snat" {
  description = "Enable outbound SNAT rules"
  type        = bool
  default     = true
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
