resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = var.vmss_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.vm_size
  instances           = var.instance_count
  admin_username      = var.admin_username

  disable_password_authentication = var.public_key_data != "" ? true : false

  network_interface {
    name    = "nic-vmss"
    primary = true

    ip_configuration {
      name      = "TestIPConfiguration"
      primary   = true
      subnet_id = var.subnet_id
    }
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.image_version
  }

  dynamic "admin_ssh_key" {
    for_each = var.public_key_data != "" ? [1] : []
    content {
      username   = var.admin_username
      public_key = var.public_key_data
    }
  }

  tags = var.common_tags
}
