resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vm_name
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size

  admin_username                  = var.admin_username
  disable_password_authentication = var.disable_password_authentication

  availability_set_id = var.availability_set_id
  zone                = var.zone

  network_interface_ids = var.network_interface_ids

  # Optional features for enhanced capabilities
  encryption_at_host_enabled       = var.encryption_at_host_enabled
  dedicated_host_id                = var.dedicated_host_id
  computer_name                    = var.computer_name
  user_data                        = var.user_data
  patch_mode                       = var.patch_mode
  patch_assessment_mode            = var.patch_assessment_mode
  virtual_machine_scale_set_id     = var.virtual_machine_scale_set_id
  priority                         = var.vm_priority
  eviction_policy                  = var.eviction_policy

  os_disk {
    caching              = var.os_disk_caching
    storage_account_type = var.os_disk_storage_account_type
    disk_encryption_set_id = var.os_disk_encryption_set_id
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
