# VM Scale Set Module

Creates an Azure VM Scale Set for auto-scaling and managing groups of identical VMs.

## Usage

```hcl
module "vmss" {
  source = "./Modules/compute/vmss"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vmss_name           = "vmss-app-001"
  instance_count      = 2
  subnet_id           = azurerm_subnet.app.id
  public_key_data     = file("~/.ssh/id_rsa.pub")
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| resource_group_name | Resource group | string | Required |
| location | Azure region | string | Required |
| vmss_name | VMSS name | string | Required |
| instance_count | Number of instances | number | 2 |
| subnet_id | Subnet ID | string | Required |
| public_key_data | SSH public key | string | "" |

## Outputs

- `id` - VMSS ID
- `name` - VMSS name
- `identity_principal_id` - System-assigned identity
