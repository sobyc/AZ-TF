# Terraform backend configuration for remote state management
# Uncomment and configure once you have set up the Azure Storage Account

# terraform {
#   backend "azurerm" {
#     resource_group_name  = "rg-terraform-state"
#     storage_account_name = "sttrstate"
#     container_name       = "tfstate"
#     key                  = "terraform.tfstate"
#   }
# }

# For local development, Terraform will use local state file (terraform.tfstate)
