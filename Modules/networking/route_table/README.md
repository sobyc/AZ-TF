# Route Table Module

Creates an Azure Route Table with configurable custom routes for traffic routing.

## Usage

```hcl
module "route_table" {
  source = "./Modules/networking/route_table"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  route_table_name    = "rt-firewall-001"
  
  routes = [
    {
      name           = "ToFirewall"
      address_prefix = "10.0.0.0/16"
      next_hop_type  = "VirtualAppliance"
      next_hop_in_ip_address = "10.0.1.4"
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
| route_table_name | Route table name | string |
| disable_bgp_route_propagation | Disable BGP | bool |
| routes | List of routes | list(object) |

## Outputs

- `id` - Route Table ID
- `name` - Route Table name
