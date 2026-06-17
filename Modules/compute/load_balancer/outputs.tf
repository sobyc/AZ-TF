output "id" {
  description = "The ID of the load balancer"
  value       = azurerm_lb.lb.id
}

output "name" {
  description = "The name of the load balancer"
  value       = azurerm_lb.lb.name
}

output "frontend_ip_configuration" {
  description = "Frontend IP configuration"
  value       = azurerm_lb.lb.frontend_ip_configuration
}

output "private_ip_address" {
  description = "Private IP address of the load balancer"
  value       = try(azurerm_lb.lb.private_ip_address, null)
}
