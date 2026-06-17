output "id" {
  description = "The ID of the action group"
  value       = azurerm_monitor_action_group.action_group.id
}

output "name" {
  description = "The name of the action group"
  value       = azurerm_monitor_action_group.action_group.name
}
