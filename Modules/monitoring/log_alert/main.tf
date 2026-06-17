resource "azurerm_monitor_scheduled_query_rules_alert_v2" "alert" {
  name                 = var.alert_name
  resource_group_name  = var.resource_group_name
  location             = var.location
  scopes               = var.scopes
  description          = var.description
  enabled              = var.alert_enabled
  severity             = var.severity
  window_duration      = var.window_size
  evaluation_frequency = var.evaluation_frequency
  tags                 = var.common_tags

  criteria {
    query                   = var.query
    time_aggregation_method = var.time_aggregation_method
    threshold               = var.threshold
    operator                = var.operator
  }

  action {
    action_groups = [var.action_group_id]
  }
}
