variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_insights_name" {
  description = "Name of the Application Insights resource"
  type        = string
}

variable "application_type" {
  description = "Application type (e.g., web, other)"
  type        = string
  default     = "web"
}

variable "workspace_id" {
  description = "Log Analytics Workspace ID"
  type        = string
  default     = ""
}

variable "daily_data_cap_in_gb" {
  description = "Daily data cap in GB"
  type        = number
  default     = 0
}

variable "retention_days" {
  description = "Data retention in days (30-730)"
  type        = number
  default     = 90
}

variable "disable_ip_masking" {
  description = "Disable IP masking"
  type        = bool
  default     = false
}

variable "sampling_percentage" {
  description = "Adaptive sampling percentage (0-100)"
  type        = number
  default     = 100
}

variable "enable_connected_services" {
  description = "Enable connected services"
  type        = bool
  default     = true
}

variable "local_authentication_disabled" {
  description = "Disable local authentication"
  type        = bool
  default     = false
}

variable "internet_ingestion_enabled" {
  description = "Enable internet ingestion"
  type        = bool
  default     = true
}

variable "internet_query_enabled" {
  description = "Enable internet query"
  type        = bool
  default     = true
}

variable "force_customer_storage_for_profiler" {
  description = "Force customer storage for profiler"
  type        = bool
  default     = false
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
