# Virtual Network Module

Creates an Azure Virtual Network with customizable address space and DNS configuration.

## Usage

```hcl
module "vnet" {
  source = "./Modules/networking/vnet"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = "vnet-prod-001"
  address_space       = ["10.0.0.0/16"]
  dns_servers         = ["8.8.8.8", "8.8.4.4"]
  common_tags         = var.common_tags
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| resource_group_name | Name of resource group | string | Required |
| location | Azure region | string | Required |
| vnet_name | VNet name | string | Required |
| address_space | Address space | list(string) | ["10.0.0.0/16"] |
| dns_servers | DNS servers | list(string) | [] |
| common_tags | Common tags | map(string) | {} |

## Outputs

- `id` - Virtual Network ID
- `name` - Virtual Network name
- `address_space` - Address space list
