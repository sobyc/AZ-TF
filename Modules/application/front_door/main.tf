resource "azurerm_cdn_frontdoor_profile" "front_door" {
  name                = var.front_door_name
  resource_group_name = var.resource_group_name
  sku_name            = var.sku_name

  tags = var.common_tags
}

resource "azurerm_cdn_frontdoor_origin_group" "origin_group" {
  name                     = "origin-group-default"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.front_door.id
  session_affinity_enabled = var.session_affinity_enabled

  load_balancing {
    additional_latency_in_milliseconds = var.additional_latency_milliseconds
    sample_size                        = var.sample_size
    successful_samples_required        = var.successful_samples_required
  }
}

resource "azurerm_cdn_frontdoor_origin" "origins" {
  for_each = { for idx, host in var.backend_hosts : idx => host }

  name                           = "origin-${each.key}"
  cdn_frontdoor_origin_group_id  = azurerm_cdn_frontdoor_origin_group.origin_group.id
  enabled                        = true
  certificate_name_check_enabled = var.certificate_name_check_enabled

  host_name          = each.value.hostname
  http_port          = var.http_port
  https_port         = var.https_port
  origin_host_header = each.value.hostname
  priority           = each.key + 1
  weight             = 1000
}
