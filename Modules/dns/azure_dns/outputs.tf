output "id" {
  description = "The ID of the DNS zone"
  value       = azurerm_dns_zone.zone.id
}

output "name" {
  description = "The name of the DNS zone"
  value       = azurerm_dns_zone.zone.name
}

output "name_servers" {
  description = "Name servers for the DNS zone"
  value       = azurerm_dns_zone.zone.name_servers
}
