# Tags Module

Provides standardized tagging across all resources.

## Usage

```hcl
module "tags" {
  source = "./Modules/shared/tags"

  environment      = var.environment
  project_name     = var.project_name
  
  additional_tags = {
    CostCenter = "engineering"
    Owner      = "platform-team"
  }
}

# Use in other modules:
module "resource_group" {
  source = "./Modules/shared/resource_group"
  
  name     = "rg-prod-001"
  location = "eastus"
  common_tags = module.tags.tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| environment | Environment | string |
| project_name | Project name | string |
| additional_tags | Additional tags | map(string) |

## Outputs

- `tags` - Merged tags map

## Default Tags

- Environment
- Project
- ManagedBy
- CreatedAt
