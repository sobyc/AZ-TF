# Availability Set Module

Creates an Azure Availability Set for VM high availability across fault and update domains.

## Usage

```hcl
module "availability_set" {
  source = "./Modules/compute/availability_set"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  availability_set_name = "as-app-001"
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| resource_group_name | Resource group | string | Required |
| location | Azure region | string | Required |
| availability_set_name | AS name | string | Required |
| platform_fault_domain_count | Fault domains | number | 3 |
| platform_update_domain_count | Update domains | number | 5 |
| managed | Use managed AS | bool | true |

## Outputs

- `id` - Availability Set ID
- `name` - Availability Set name
