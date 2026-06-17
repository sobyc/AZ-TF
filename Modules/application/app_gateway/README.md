# Application Gateway Module

Creates an Azure Application Gateway for advanced load balancing and routing.

## Usage

```hcl
module "app_gateway" {
  source = "./Modules/application/app_gateway"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  app_gateway_name    = "appgw-prod-001"
  subnet_id           = azurerm_subnet.appgw.id
  public_ip_id        = azurerm_public_ip.appgw.id
  
  backend_address_pool_addresses = [
    "10.0.1.10",
    "10.0.1.11"
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| location | Azure region | string |
| app_gateway_name | Gateway name | string |
| subnet_id | Subnet ID | string |
| public_ip_id | Public IP ID | string |
| backend_address_pool_addresses | Backend addresses | list(string) |

## Outputs

- `id` - Gateway ID
- `name` - Gateway name
- `frontend_ip_configuration` - Frontend config
