resource "azurerm_application_insights" "app_insights" {
  name                = var.app_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = var.application_type
  workspace_id        = var.workspace_id != "" ? var.workspace_id : null
  daily_data_cap_in_gb = var.daily_data_cap_in_gb > 0 ? var.daily_data_cap_in_gb : null

  tags = var.common_tags
}
