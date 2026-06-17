# Azure DNS Zone Module

Creates an Azure DNS Zone for managing public DNS records.

## Usage

```hcl
module "dns_zone" {
  source = "./Modules/dns/azure_dns"

  resource_group_name = azurerm_resource_group.rg.name
  zone_name           = "example.com"
  
  dns_records = [
    {
      name    = "www"
      type    = "A"
      ttl     = 300
      records = ["20.20.20.20"]
    },
    {
      name    = "@"
      type    = "MX"
      ttl     = 300
      records = ["10 mail.example.com"]
    }
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| zone_name | DNS zone name | string |
| dns_records | DNS records | list(object) |

## Outputs

- `id` - DNS Zone ID
- `name` - DNS Zone name
- `name_servers` - Name servers
