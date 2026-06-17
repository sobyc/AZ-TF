variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the alert"
  type        = string
}

variable "alert_name" {
  description = "Name of the log alert"
  type        = string
}

variable "scopes" {
  description = "Resource IDs to monitor"
  type        = list(string)
}

variable "description" {
  description = "Alert description"
  type        = string
  default     = ""
}

variable "query" {
  description = "KQL query"
  type        = string
}

variable "severity" {
  description = "Severity (0-4)"
  type        = number
  default     = 2
}

variable "operator" {
  description = "Operator (Equal, GreaterThan, etc.)"
  type        = string
  default     = "GreaterThan"
}

variable "threshold" {
  description = "Threshold value"
  type        = number
}

variable "window_size" {
  description = "Window size (e.g., PT5M)"
  type        = string
  default     = "PT5M"
}

variable "evaluation_frequency" {
  description = "Evaluation frequency (e.g., PT1M)"
  type        = string
  default     = "PT1M"
}

variable "alert_enabled" {
  description = "Enable the alert"
  type        = bool
  default     = true
}

variable "mute_actions_enabled" {
  description = "Enable mute actions"
  type        = bool
  default     = false
}

variable "auto_mitigation_enabled" {
  description = "Enable automatic mitigation"
  type        = bool
  default     = false
}

variable "time_aggregation_method" {
  description = "Time aggregation method (Count, Average, Total, etc.)"
  type        = string
  default     = "Count"
}

variable "failing_periods" {
  description = "Number of failing periods to alert"
  type        = number
  default     = 1
}

variable "number_of_evaluation_periods" {
  description = "Number of evaluation periods"
  type        = number
  default     = 1
}

variable "action_group_id" {
  description = "Action group ID"
  type        = string
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
