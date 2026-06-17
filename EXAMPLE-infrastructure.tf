# Hub-Spoke Infrastructure Example
# This example demonstrates how to use the modules together for a production-ready infrastructure

# Step 1: Create Resource Group
module "resource_group" {
  source = "./Modules/shared/resource_group"

  name     = "rg-${var.project_name}-${var.environment}-hub"
  location = var.location

  common_tags = var.common_tags
}

# Step 2: Create tags module (optional, for centralized tag management)
module "tags" {
  source = "./Modules/shared/tags"

  environment      = var.environment
  project_name     = var.project_name
  additional_tags  = var.common_tags
}

# Step 3: Create Hub VNet
module "hub_vnet" {
  source = "./Modules/networking/vnet"

  resource_group_name = module.resource_group.name
  location            = var.location
  vnet_name           = "vnet-${var.project_name}-${var.environment}-hub"
  address_space       = ["10.0.0.0/16"]

  common_tags = var.common_tags

  depends_on = [module.resource_group]
}

# Step 4: Create Firewall Subnet
module "firewall_subnet" {
  source = "./Modules/networking/subnet"

  resource_group_name      = module.resource_group.name
  virtual_network_name     = module.hub_vnet.name
  subnet_name              = "AzureFirewallSubnet"
  address_prefixes         = ["10.0.0.0/26"]
  enforce_private_link_endpoint_network_policies = false

  common_tags = var.common_tags

  depends_on = [module.hub_vnet]
}

# Step 5: Create Application Subnet
module "app_subnet" {
  source = "./Modules/networking/subnet"

  resource_group_name      = module.resource_group.name
  virtual_network_name     = module.hub_vnet.name
  subnet_name              = "subnet-app"
  address_prefixes         = ["10.0.1.0/24"]
  service_endpoints        = ["Microsoft.Storage", "Microsoft.Sql"]

  common_tags = var.common_tags

  depends_on = [module.hub_vnet]
}

# Step 6: Create NSG for Application Subnet
module "app_nsg" {
  source = "./Modules/networking/nsg"

  resource_group_name = module.resource_group.name
  location            = var.location
  nsg_name            = "nsg-${var.project_name}-${var.environment}-app"

  security_rules = [
    {
      name                       = "AllowHTTP"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "AllowHTTPS"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "DenyAll"
      priority                   = 1000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]

  common_tags = var.common_tags

  depends_on = [module.resource_group]
}

# Step 7: Create Azure Firewall (requires public IP first)
# First, create public IP for firewall
resource "azurerm_public_ip" "firewall_pip" {
  name                = "pip-firewall-${var.project_name}-${var.environment}"
  location            = var.location
  resource_group_name = module.resource_group.name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = var.common_tags
}

# Then, deploy firewall
module "firewall" {
  source = "./Modules/networking/firewall"

  resource_group_name = module.resource_group.name
  location            = var.location
  firewall_name       = "afw-${var.project_name}-${var.environment}"
  public_ip_name      = azurerm_public_ip.firewall_pip.name
  subnet_id           = module.firewall_subnet.id

  common_tags = var.common_tags

  depends_on = [module.firewall_subnet, azurerm_public_ip.firewall_pip]
}

# Step 8: Create Route Table for App Subnet (routing through firewall)
module "app_route_table" {
  source = "./Modules/networking/route_table"

  resource_group_name = module.resource_group.name
  location            = var.location
  route_table_name    = "rt-${var.project_name}-${var.environment}-app"

  routes = [
    {
      name                   = "RouteToFirewall"
      address_prefix         = "0.0.0.0/0"
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = module.firewall.private_ip_address
    }
  ]

  common_tags = var.common_tags

  depends_on = [module.firewall]
}

# Step 9: Create Availability Set for VMs
module "availability_set" {
  source = "./Modules/compute/availability_set"

  resource_group_name     = module.resource_group.name
  location                = var.location
  availability_set_name   = "as-${var.project_name}-${var.environment}-app"
  platform_fault_domain_count  = 3
  platform_update_domain_count = 5

  common_tags = var.common_tags

  depends_on = [module.resource_group]
}

# Step 10: Create Application Insights for monitoring
module "app_insights" {
  source = "./Modules/monitoring/app_insights"

  resource_group_name = module.resource_group.name
  location            = var.location
  app_insights_name   = "ai-${var.project_name}-${var.environment}"
  application_type    = "web"

  common_tags = var.common_tags

  depends_on = [module.resource_group]
}

# Step 11: Create Action Group for alerts
module "action_group" {
  source = "./Modules/monitoring/action_group"

  resource_group_name = module.resource_group.name
  action_group_name   = "ag-${var.project_name}-${var.environment}"
  short_name          = "AG${upper(substr(var.environment, 0, 1))}"

  email_receivers = [
    {
      name          = "ops-team"
      email_address = "ops@company.com"
    }
  ]

  common_tags = var.common_tags

  depends_on = [module.resource_group]
}

# ===== OUTPUTS =====
# Aggregate key outputs for reference
