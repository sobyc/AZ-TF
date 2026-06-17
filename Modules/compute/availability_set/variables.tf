variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "availability_set_name" {
  description = "Name of the availability set"
  type        = string
}

variable "platform_fault_domain_count" {
  description = "Number of fault domains"
  type        = number
  default     = 3
}

variable "platform_update_domain_count" {
  description = "Number of update domains"
  type        = number
  default     = 5
}

variable "managed" {
  description = "Use managed availability set"
  type        = bool
  default     = true
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
