# IMPLEMENTATION GUIDE

## Overview
This Terraform configuration provides a complete, modular infrastructure setup for Azure. Follow this guide to implement a hub-spoke topology with monitoring and security.

---

## Prerequisites

### 1. Azure Account & CLI
```bash
# Install Azure CLI
winget install Microsoft.AzureCLI

# Login to Azure
az login

# Set default subscription
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### 2. Terraform Installation
```bash
winget install HashiCorp.Terraform
```

### 3. Verify Installation
```bash
terraform version
az version
```

---

## Phase 1: Initialize & Plan

### Step 1: Initialize Terraform
```bash
cd c:\Project S\AZ-TF
terraform init
```

### Step 2: Validate Configuration
```bash
terraform validate
terraform fmt -recursive
```

### Step 3: Create Environment
Choose your environment:
```bash
# Development
terraform plan -var-file="environments/dev/terraform.tfvars" -out=tfplan

# Staging
terraform plan -var-file="environments/staging/terraform.tfvars" -out=tfplan

# Production
terraform plan -var-file="environments/production/terraform.tfvars" -out=tfplan
```

---

## Phase 2: Deploy Infrastructure

### Step 4: Review Plan
```bash
terraform show tfplan
```

### Step 5: Apply Configuration
```bash
# Development
terraform apply -var-file="environments/dev/terraform.tfvars"

# Staging
terraform apply -var-file="environments/staging/terraform.tfvars"

# Production
terraform apply -var-file="environments/production/terraform.tfvars"
```

---

## Phase 3: Post-Deployment

### Step 6: Verify Deployment
```bash
# List resources
terraform state list

# Show specific resource
terraform state show module.resource_group.azurerm_resource_group.rg

# Get outputs
terraform output
```

### Step 7: Configure Remote State (Optional)
Create Azure Storage for state management:
```bash
# Create storage account
az storage account create \
  --name sttrstate \
  --resource-group rg-terraform-state \
  --location eastus

# Create container
az storage container create \
  --name tfstate \
  --account-name sttrstate
```

Uncomment backend block in `backend.tf` and reinitialize:
```bash
terraform init
```

---

## Module Usage Examples

### Example 1: Deploy VNet with Subnets
```hcl
module "vnet" {
  source = "./Modules/networking/vnet"
  
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  vnet_name           = "vnet-prod-001"
  address_space       = ["10.0.0.0/16"]
  common_tags         = var.common_tags
}

module "subnet" {
  source = "./Modules/networking/subnet"
  
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = module.vnet.name
  subnet_name          = "subnet-app-001"
  address_prefixes     = ["10.0.1.0/24"]
  common_tags          = var.common_tags
}
```

### Example 2: Deploy VMs with Load Balancer
```hcl
module "lb" {
  source = "./Modules/compute/load_balancer"
  
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  load_balancer_name  = "lb-app-001"
  sku                 = "Standard"
  
  frontend_ip_configuration = {
    name                 = "frontend"
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
  
  common_tags = var.common_tags
}
```

### Example 3: Setup Monitoring
```hcl
module "app_insights" {
  source = "./Modules/monitoring/app_insights"
  
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  app_insights_name   = "ai-prod-001"
  common_tags         = var.common_tags
}

module "metric_alert" {
  source = "./Modules/monitoring/metric_alert"
  
  resource_group_name = azurerm_resource_group.rg.name
  alert_name          = "cpu-alert"
  scopes              = [azurerm_virtual_machine.vm.id]
  metric_namespace    = "Microsoft.Compute/virtualMachines"
  metric_name         = "Percentage CPU"
  threshold           = 80
  action_group_id     = module.action_group.id
  common_tags         = var.common_tags
}
```

---

## Application Landing Zone (Post-Infrastructure)

Once infrastructure is deployed, applications can land on:

### 1. **Compute Layer**
- Virtual Machines (with Availability Sets/Zones)
- VM Scale Sets (auto-scaling)
- App Services (managed platform)
- AKS (Kubernetes)

### 2. **Network Layer**
- Load Balancer (Layer 4)
- Application Gateway (Layer 7, WAF)
- Front Door (global, multi-region)

### 3. **Data Layer**
- Azure SQL Database
- Cosmos DB
- Storage Accounts
- Redis Cache

### 4. **Observability**
- Application Insights (APM)
- Log Analytics (centralized logging)
- Metric Alerts (thresholds)
- Log Alerts (KQL queries)

---

## Management Commands

### Workspace Management
```bash
# Create workspace for environment
terraform workspace new dev
terraform workspace new staging
terraform workspace new production

# List workspaces
terraform workspace list

# Select workspace
terraform workspace select production
```

### State Management
```bash
# Lock state (prevents concurrent modifications)
terraform plan -lock=true

# Backup state
terraform state pull > backup.tfstate

# Recover from backup
terraform state push backup.tfstate

# Remove resource from state
terraform state rm module.resource_group
```

### Cleanup
```bash
# Destroy infrastructure
terraform destroy -var-file="environments/dev/terraform.tfvars"

# Destroy specific module
terraform destroy -var-file="environments/dev/terraform.tfvars" -target=module.resource_group
```

---

## Best Practices

1. **Always run validate & fmt before commit**
   ```bash
   terraform validate && terraform fmt -recursive
   ```

2. **Review plan carefully**
   ```bash
   terraform plan -out=tfplan
   terraform show tfplan
   ```

3. **Use workspaces for environments**
   ```bash
   terraform workspace select production
   terraform apply
   ```

4. **Lock state for production**
   - Use remote backend (Azure Storage)
   - Enable state locking

5. **Version control everything**
   - Commit .tf files
   - Commit .tfvars for environments
   - Ignore .tfstate files (.gitignore provided)

6. **Document modules**
   - Each module has README.md
   - Include usage examples

7. **Tag all resources**
   - Use tags module for consistency
   - Enable cost tracking

---

## Troubleshooting

### Issue: "authentication failed"
```bash
az login
az account set --subscription "SUBSCRIPTION_ID"
```

### Issue: "The subscription is not registered"
```bash
az provider register --namespace Microsoft.Compute
az provider register --namespace Microsoft.Network
```

### Issue: "Resource already exists"
```bash
# Refresh state
terraform refresh

# Check state
terraform state list
terraform state show <resource>
```

### Issue: "Timeout waiting for..."
- Check firewall rules
- Verify subnet configuration
- Check service availability in region

---

## Next Steps

1. Update `terraform.tfvars` with your values
2. Run `terraform init` to initialize
3. Use `EXAMPLE-infrastructure.tf` as reference
4. Deploy to dev environment first
5. Test applications on landing zone
6. Promote to staging
7. Deploy to production

---

## Support & Resources

- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Well-Architected Framework](https://learn.microsoft.com/en-us/azure/architecture/framework/)
- [Hub-Spoke Topology](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/hybrid-networking/hub-spoke)

