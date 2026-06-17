# Front Door Module

Creates an Azure Front Door for global load balancing and DDoS protection.

## Usage

```hcl
module "front_door" {
  source = "./Modules/application/front_door"

  resource_group_name = azurerm_resource_group.rg.name
  front_door_name     = "afd-global-001"
  sku_name            = "Standard_AzureFrontDoor"
  
  backend_hosts = [
    { hostname = "app-east.azurewebsites.net" },
    { hostname = "app-west.azurewebsites.net" }
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| front_door_name | Front Door name | string |
| sku_name | SKU (Standard/Premium) | string |
| backend_hosts | Backend hosts | list(object) |

## Outputs

- `id` - Front Door ID
- `name` - Front Door name
- `frontend_endpoint` - Frontend endpoint
