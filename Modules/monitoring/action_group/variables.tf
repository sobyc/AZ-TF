variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "short_name" {
  description = "Short name for the action group"
  type        = string
  validation {
    condition     = length(var.short_name) <= 12
    error_message = "Short name must be 12 characters or less."
  }
}

variable "action_group_name" {
  description = "Name of the action group"
  type        = string
}

variable "email_receivers" {
  description = "Email receivers"
  type = list(object({
    name          = string
    email_address = string
  }))
  default = []
}

variable "webhook_receivers" {
  description = "Webhook receivers"
  type = list(object({
    name        = string
    service_uri = string
  }))
  default = []
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
