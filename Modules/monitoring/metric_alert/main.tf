resource "azurerm_monitor_metric_alert" "alert" {
  name                = var.alert_name
  resource_group_name = var.resource_group_name
  scopes              = var.scopes
  description         = var.description
  enabled             = true
  severity            = 2
  frequency           = var.frequency
  window_size         = var.window_size
  tags                = var.common_tags

  criteria {
    metric_name      = var.metric_name
    metric_namespace = var.metric_namespace
    operator         = var.operator
    threshold        = var.threshold
    aggregation      = var.aggregation
  }

  action {
    action_group_id = var.action_group_id
  }
}
