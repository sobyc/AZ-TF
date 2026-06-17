# Metric Alert Module

Creates an Azure Monitor Metric Alert for threshold-based monitoring.

## Usage

```hcl
module "metric_alert" {
  source = "./Modules/monitoring/metric_alert"

  resource_group_name = azurerm_resource_group.rg.name
  alert_name          = "high-cpu-alert"
  scopes              = [azurerm_virtual_machine.vm.id]
  metric_namespace    = "Microsoft.Compute/virtualMachines"
  metric_name         = "Percentage CPU"
  operator            = "GreaterThan"
  threshold           = 80
  aggregation         = "Average"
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
| metric_namespace | Metric namespace | string |
| metric_name | Metric name | string |
| threshold | Threshold | number |
| action_group_id | Action Group ID | string |

## Outputs

- `id` - Alert ID
- `name` - Alert name
