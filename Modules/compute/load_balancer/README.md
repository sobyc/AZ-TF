# Load Balancer Module

Creates an Azure Load Balancer for distributing traffic across multiple resources.

## Usage

```hcl
module "load_balancer" {
  source = "./Modules/compute/load_balancer"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  load_balancer_name  = "lb-app-001"
  sku                 = "Standard"
  
  frontend_ip_configuration = {
    name              = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.lb_ip.id
  }
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| location | Azure region | string |
| load_balancer_name | LB name | string |
| sku | SKU (Basic/Standard) | string |
| frontend_ip_configuration | Frontend IP config | object |

## Outputs

- `id` - Load Balancer ID
- `name` - Load Balancer name
- `frontend_ip_configuration` - Frontend IP details
