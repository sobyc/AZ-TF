# App Service Module

Creates an Azure App Service with configurable plan, runtime, and application settings.

## Usage

```hcl
module "app_service" {
  source = "./Modules/application/app_service"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  app_service_name    = "app-myapp-001"
  app_service_plan_name = "plan-myapp-001"
  os_type             = "Linux"
  sku_name            = "P1V2"
  docker_image_name   = "myregistry.azurecr.io/myimage:latest"
  
  app_settings = {
    ENVIRONMENT = "production"
  }
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| resource_group_name | Resource group | string |
| location | Azure region | string |
| app_service_name | App Service name | string |
| app_service_plan_name | Plan name | string |
| os_type | OS (Linux/Windows) | string |
| sku_name | SKU name | string |
| app_settings | App settings map | map(string) |

## Outputs

- `app_service_id` - App Service ID
- `app_service_name` - App Service name
- `app_service_default_hostname` - Default hostname
