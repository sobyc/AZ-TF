variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "alert_name" {
  description = "Name of the metric alert"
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

variable "metric_namespace" {
  description = "Metric namespace"
  type        = string
}

variable "metric_name" {
  description = "Metric name"
  type        = string
}

variable "operator" {
  description = "Comparison operator"
  type        = string
  default     = "GreaterThan"
}

variable "threshold" {
  description = "Threshold value"
  type        = number
}

variable "aggregation" {
  description = "Aggregation method"
  type        = string
  default     = "Average"
}

variable "window_size" {
  description = "Window size (e.g., PT5M for 5 minutes)"
  type        = string
  default     = "PT5M"
}

variable "frequency" {
  description = "Frequency (e.g., PT1M for 1 minute)"
  type        = string
  default     = "PT1M"
}

variable "severity" {
  description = "Alert severity (0-4, 0=Critical)"
  type        = number
  default     = 2
}

variable "auto_mitigate_enabled" {
  description = "Enable auto-mitigation"
  type        = bool
  default     = false
}

variable "enabled" {
  description = "Enable the alert"
  type        = bool
  default     = true
}

variable "evaluation_periods" {
  description = "Number of evaluation periods"
  type        = number
  default     = 1
}

variable "failure_threshold" {
  description = "Number of evaluation periods before alert fires"
  type        = number
  default     = 1
}

variable "treat_missing_data" {
  description = "How to treat missing data (notSpecified, missingData, notBreaching)"
  type        = string
  default     = "notSpecified"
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
