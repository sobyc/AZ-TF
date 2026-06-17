output "id" {
  description = "The ID of the availability set"
  value       = azurerm_availability_set.as.id
}

output "name" {
  description = "The name of the availability set"
  value       = azurerm_availability_set.as.name
}
