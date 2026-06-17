locals {
  default_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "Terraform"
    CreatedAt   = formatdate("YYYY-MM-DD", timestamp())
  }

  merged_tags = merge(local.default_tags, var.additional_tags)
}

output "tags" {
  description = "Merged tags"
  value       = local.merged_tags
}
