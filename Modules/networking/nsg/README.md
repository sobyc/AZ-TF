# Network Security Group (NSG) Module

Creates an Azure Network Security Group with configurable security rules.

## Usage

```hcl
module "nsg" {
  source = "./Modules/networking/nsg"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  nsg_name            = "nsg-app-001"
  
  security_rules = [
    {
      name                       = "AllowHTTP"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group name | string |
| location | Azure region | string |
| nsg_name | NSG name | string |
| security_rules | List of security rules | list(object) |

## Outputs

- `id` - NSG ID
- `name` - NSG name
