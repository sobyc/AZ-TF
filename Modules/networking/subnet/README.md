# Subnet Module

Creates an Azure Subnet within a Virtual Network with configurable service endpoints and policies.

## Usage

```hcl
module "subnet" {
  source = "./Modules/networking/subnet"

  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  subnet_name         = "subnet-app-001"
  address_prefixes    = ["10.0.1.0/24"]
  service_endpoints   = ["Microsoft.Storage", "Microsoft.Sql"]
  common_tags         = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group name | string |
| virtual_network_name | VNet name | string |
| subnet_name | Subnet name | string |
| address_prefixes | Address prefixes | list(string) |
| service_endpoints | Service endpoints | list(string) |

## Outputs

- `id` - Subnet ID
- `name` - Subnet name
- `address_prefixes` - Address prefixes
