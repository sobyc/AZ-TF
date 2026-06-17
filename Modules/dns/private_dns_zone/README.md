# Private DNS Zone Module

Creates an Azure Private DNS Zone for internal DNS resolution.

## Usage

```hcl
module "private_dns_zone" {
  source = "./Modules/dns/private_dns_zone"

  resource_group_name = azurerm_resource_group.rg.name
  zone_name           = "internal.local"
  virtual_network_id  = azurerm_virtual_network.vnet.id
  
  dns_a_records = [
    {
      name    = "db"
      ttl     = 300
      records = ["10.0.1.10"]
    },
    {
      name    = "app"
      ttl     = 300
      records = ["10.0.2.10"]
    }
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| zone_name | Private DNS zone name | string |
| virtual_network_id | VNet ID for linking | string |
| dns_a_records | A records | list(object) |

## Outputs

- `id` - Private DNS Zone ID
- `name` - Private DNS Zone name
