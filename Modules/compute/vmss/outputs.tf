output "id" {
  description = "The ID of the VM Scale Set"
  value       = azurerm_linux_virtual_machine_scale_set.vmss.id
}

output "name" {
  description = "The name of the VM Scale Set"
  value       = azurerm_linux_virtual_machine_scale_set.vmss.name
}

output "identity_principal_id" {
  description = "Principal ID of the system-assigned identity"
  value       = try(azurerm_linux_virtual_machine_scale_set.vmss.identity[0].principal_id, null)
}
