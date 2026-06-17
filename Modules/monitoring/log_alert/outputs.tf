output "id" {
  description = "The ID of the log alert"
  value       = azurerm_monitor_scheduled_query_rules_alert_v2.alert.id
}

output "name" {
  description = "The name of the log alert"
  value       = azurerm_monitor_scheduled_query_rules_alert_v2.alert.name
}
