# Virtual Machine Module

Creates an Azure Linux Virtual Machine with configurable sizing, image, and networking.

## Usage

```hcl
module "vm" {
  source = "./Modules/compute/virtual_machine"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vm_name             = "vm-app-001"
  vm_size             = "Standard_D2s_v3"
  network_interface_ids = [azurerm_network_interface.nic.id]
  public_key_data     = file("~/.ssh/id_rsa.pub")
  
  common_tags = var.common_tags
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| resource_group_name | Resource group | string | Required |
| location | Azure region | string | Required |
| vm_name | VM name | string | Required |
| vm_size | VM size | string | Standard_B2s |
| network_interface_ids | NIC IDs | list(string) | Required |
| public_key_data | SSH public key | string | "" |
| availability_set_id | Availability set | string | null |
| zone | Availability zone | string | null |

## Outputs

- `id` - VM ID
- `name` - VM name
- `private_ip_address` - Private IP
- `virtual_machine_id` - VM identifier
