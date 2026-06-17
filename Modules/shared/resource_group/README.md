# Resource Group Module

Creates an Azure Resource Group to organize and manage resources.

## Usage

```hcl
module "resource_group" {
  source = "./Modules/shared/resource_group"

  name     = "rg-prod-001"
  location = "eastus"
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| name | Resource group name | string |
| location | Azure region | string |
| common_tags | Common tags | map(string) |

## Outputs

- `id` - Resource Group ID
- `name` - Resource Group name
- `location` - Location
