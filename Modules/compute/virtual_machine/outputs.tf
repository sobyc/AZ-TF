output "id" {
  description = "The ID of the virtual machine"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "name" {
  description = "The name of the virtual machine"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "private_ip_address" {
  description = "Private IP address"
  value       = azurerm_linux_virtual_machine.vm.private_ip_address
}

output "virtual_machine_id" {
  description = "Virtual machine ID (for use with Azure services)"
  value       = azurerm_linux_virtual_machine.vm.virtual_machine_id
}
