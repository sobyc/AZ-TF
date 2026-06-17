# Action Group Module

Creates an Azure Monitor Action Group for alert notifications.

## Usage

```hcl
module "action_group" {
  source = "./Modules/monitoring/action_group"

  resource_group_name = azurerm_resource_group.rg.name
  action_group_name   = "ag-prod-001"
  short_name          = "ProdAG"
  
  email_receivers = [
    {
      name          = "ops-team"
      email_address = "ops@company.com"
    }
  ]
  
  webhook_receivers = [
    {
      name        = "pagerduty"
      service_uri = "https://events.pagerduty.com/..."
    }
  ]
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| action_group_name | AG name | string |
| short_name | Short name | string |
| email_receivers | Email receivers | list(object) |
| webhook_receivers | Webhook receivers | list(object) |

## Outputs

- `id` - Action Group ID
- `name` - Action Group name
