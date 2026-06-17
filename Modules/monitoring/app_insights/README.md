# Application Insights Module

Creates an Azure Application Insights resource for APM and diagnostics.

## Usage

```hcl
module "app_insights" {
  source = "./Modules/monitoring/app_insights"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  app_insights_name   = "ai-prod-001"
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.law.id
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| location | Azure region | string |
| app_insights_name | App Insights name | string |
| application_type | Application type | string |
| workspace_id | Log Analytics Workspace | string |

## Outputs

- `id` - App Insights ID
- `name` - App Insights name
- `instrumentation_key` - Instrumentation key
- `connection_string` - Connection string
- `app_id` - Application ID
