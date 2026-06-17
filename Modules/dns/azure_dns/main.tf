resource "azurerm_dns_zone" "zone" {
  name                = var.zone_name
  resource_group_name = var.resource_group_name

  tags = var.common_tags
}

resource "azurerm_dns_a_record" "a_records" {
  for_each = { for idx, record in var.dns_records : idx => record if record.type == "A" }

  name                = each.value.name
  zone_name           = azurerm_dns_zone.zone.name
  resource_group_name = var.resource_group_name
  ttl                 = each.value.ttl
  records             = each.value.records
}

resource "azurerm_dns_cname_record" "cname_records" {
  for_each = { for idx, record in var.dns_records : idx => record if record.type == "CNAME" }

  name                = each.value.name
  zone_name           = azurerm_dns_zone.zone.name
  resource_group_name = var.resource_group_name
  ttl                 = each.value.ttl
  record              = each.value.records[0]
}

resource "azurerm_dns_mx_record" "mx_records" {
  for_each = { for idx, record in var.dns_records : idx => record if record.type == "MX" }

  name                = each.value.name == "@" ? "@" : each.value.name
  zone_name           = azurerm_dns_zone.zone.name
  resource_group_name = var.resource_group_name
  ttl                 = each.value.ttl

  dynamic "record" {
    for_each = each.value.records
    content {
      preference = tonumber(split(" ", record.value)[0])
      exchange   = split(" ", record.value)[1]
    }
  }
}
