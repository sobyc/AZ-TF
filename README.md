# Azure Infrastructure as Code - Terraform

Enterprise-grade Terraform modules for scalable Azure infrastructure deployment.

## Project Structure

```
AZ-TF/
├── Modules/
│   ├── networking/          # Network resources (VNet, Subnet, NSG, Firewall)
│   ├── compute/             # Compute resources (VMs, VMSS, Load Balancer)
│   ├── application/         # Application services (App Service, App Gateway, Front Door)
│   ├── dns/                 # DNS resources (Azure DNS, Private DNS)
│   ├── monitoring/          # Observability (App Insights, Alerts, Actions)
│   └── shared/              # Shared resources (Resource Groups, Tags)
├── environments/            # Environment-specific configurations (dev, staging, prod)
├── versions.tf              # Provider version constraints
├── main.tf                  # Root module orchestration
├── variables.tf             # Root input variables
├── outputs.tf               # Root outputs
├── terraform.tfvars         # Environment-specific values
└── backend.tf               # Remote state configuration
```

## Prerequisites

- Terraform >= 1.5
- Azure CLI configured with valid credentials
- Azure subscription with appropriate permissions

## Quick Start

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate Configuration

```bash
terraform validate
```

### 3. Plan Deployment

```bash
terraform plan -out=tfplan
```

### 4. Apply Configuration

```bash
terraform apply tfplan
```

## Module Structure

Each module follows a standard pattern:

```
module_name/
├── main.tf          # Resource definitions
├── variables.tf     # Input variables with validation
├── outputs.tf       # Output values
├── versions.tf      # Provider constraints
└── README.md        # Module documentation
```

## Environment Management

### Development
```bash
terraform workspace new dev
terraform plan -var-file=environments/dev/terraform.tfvars
```

### Staging
```bash
terraform workspace new staging
terraform plan -var-file=environments/staging/terraform.tfvars
```

### Production
```bash
terraform workspace new production
terraform plan -var-file=environments/production/terraform.tfvars
```

## Remote State Configuration

To enable remote state management:

1. Create an Azure Storage Account for state:
   ```bash
   az storage account create --name sttrstate --resource-group rg-terraform-state --location eastus
   az storage container create --name tfstate --account-name sttrstate
   ```

2. Uncomment the backend block in `backend.tf`

3. Re-initialize Terraform:
   ```bash
   terraform init
   ```

## Best Practices

- ✅ Always use `terraform validate` before committing
- ✅ Use `terraform fmt` to maintain consistent formatting
- ✅ Review `terraform plan` output carefully before applying
- ✅ Store sensitive data in Azure Key Vault or environment variables
- ✅ Use remote state for production environments
- ✅ Implement RBAC to control Terraform execution
- ✅ Tag all resources for cost tracking and compliance

## Common Commands

```bash
# Validate syntax
terraform validate

# Format code
terraform fmt -recursive

# Show current state
terraform show

# List resources
terraform state list

# Remove resource from state
terraform state rm <resource>

# Refresh state
terraform refresh
```

## Troubleshooting

### Authentication Issues
```bash
az login
az account set --subscription <subscription-id>
```

### State Lock Issues
```bash
terraform force-unlock <LOCK_ID>
```

### Provider Updates
```bash
terraform init -upgrade
```

## Contributing

When adding new modules:
1. Follow the standard module structure
2. Include comprehensive README.md
3. Add validation rules to variables
4. Document all outputs
5. Test in dev environment first

## Support

For issues or questions, refer to the individual module README files.
