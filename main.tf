# Root main.tf - Orchestrate module calls

# Module calls will be added here as you build out the infrastructure
# Example:
# module "resource_group" {
#   source = "./Modules/shared/resource_group"
#   
#   name                = local.rg_name
#   location            = var.location
#   environment         = var.environment
#   common_tags         = var.common_tags
# }
#
# module "vnet" {
#   source = "./Modules/networking/vnet"
#   
#   resource_group_name = module.resource_group.name
#   location            = var.location
#   environment         = var.environment
#   project_name        = var.project_name
#   common_tags         = var.common_tags
# }

locals {
  naming_prefix = "${var.project_name}-${var.environment}"
  rg_name       = "rg-${local.naming_prefix}-001"
}
