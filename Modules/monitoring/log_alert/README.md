# Log Alert Module

Creates an Azure Monitor Log Alert based on KQL queries.

## Usage

```hcl
module "log_alert" {
  source = "./Modules/monitoring/log_alert"

  resource_group_name = azurerm_resource_group.rg.name
  alert_name          = "high-error-rate"
  scopes              = [azurerm_log_analytics_workspace.law.id]
  query               = "AppServiceHTTPLogs | where ResultDescription contains 'Error' | count"
  operator            = "GreaterThan"
  threshold           = 10
  severity            = 2
  action_group_id     = azurerm_monitor_action_group.action_group.id
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| alert_name | Alert name | string |
| scopes | Resource IDs | list(string) |
| query | KQL query | string |
| threshold | Threshold | number |
| action_group_id | Action Group ID | string |

## Outputs

- `id` - Alert ID
- `name` - Alert name
