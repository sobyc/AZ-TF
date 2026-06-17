# Azure Firewall Module

Deploys an Azure Firewall with public IP for centralized network traffic filtering and routing.

## Usage

```hcl
module "firewall" {
  source = "./Modules/networking/firewall"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  firewall_name       = "afw-hub-001"
  public_ip_name      = "pip-afw-hub-001"
  subnet_id           = azurerm_subnet.firewall.id
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group name | string |
| location | Azure region | string |
| firewall_name | Firewall name | string |
| public_ip_name | Public IP name | string |
| subnet_id | Subnet ID (must be AzureFirewallSubnet) | string |
| firewall_policy_id | Firewall policy ID | string |

## Outputs

- `id` - Firewall ID
- `name` - Firewall name
- `private_ip_address` - Private IP
- `public_ip_address` - Public IP

## Notes

- Requires a subnet named `AzureFirewallSubnet` with minimum /26 address space
- Standard tier is suitable for most scenarios
