output "id" {
  description = "The ID of the Application Insights resource"
  value       = azurerm_application_insights.app_insights.id
}

output "name" {
  description = "The name of the Application Insights resource"
  value       = azurerm_application_insights.app_insights.name
}

output "instrumentation_key" {
  description = "Instrumentation key"
  value       = azurerm_application_insights.app_insights.instrumentation_key
  sensitive   = true
}

output "connection_string" {
  description = "Connection string"
  value       = azurerm_application_insights.app_insights.connection_string
  sensitive   = true
}

output "app_id" {
  description = "Application ID"
  value       = azurerm_application_insights.app_insights.app_id
}
