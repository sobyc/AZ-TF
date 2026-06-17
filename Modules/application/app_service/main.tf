resource "azurerm_service_plan" "plan" {
  name                = var.app_service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = var.os_type
  sku_name            = var.sku_name

  tags = var.common_tags
}

resource "azurerm_linux_web_app" "app_service" {
  count               = var.os_type == "Linux" ? 1 : 0
  name                = var.app_service_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    application_stack {
      docker_image_name        = var.docker_image_name != "" ? var.docker_image_name : null
      docker_registry_url      = var.docker_registry_url != "" ? var.docker_registry_url : null
      docker_registry_username = ""
      docker_registry_password = ""
    }
  }

  app_settings = var.app_settings

  tags = var.common_tags
}

resource "azurerm_windows_web_app" "app_service_windows" {
  count               = var.os_type == "Windows" ? 1 : 0
  name                = var.app_service_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {}

  app_settings = var.app_settings

  tags = var.common_tags
}
