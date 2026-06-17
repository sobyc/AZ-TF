output "id" {
  description = "The ID of the Application Gateway"
  value       = azurerm_application_gateway.appgw.id
}

output "name" {
  description = "The name of the Application Gateway"
  value       = azurerm_application_gateway.appgw.name
}

output "frontend_ip_configuration" {
  description = "Frontend IP configuration"
  value       = azurerm_application_gateway.appgw.frontend_ip_configuration
}
