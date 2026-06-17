output "id" {
  description = "The ID of the Front Door"
  value       = azurerm_cdn_frontdoor_profile.front_door.id
}

output "name" {
  description = "The name of the Front Door"
  value       = azurerm_cdn_frontdoor_profile.front_door.name
}

output "frontend_endpoint" {
  description = "Frontend endpoint of the Front Door"
  value       = azurerm_cdn_frontdoor_profile.front_door.frontend_endpoint
}
