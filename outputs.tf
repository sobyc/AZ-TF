# Root level outputs will aggregate module outputs
# Add outputs as you integrate modules

output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "location" {
  description = "Azure region"
  value       = var.location
}
