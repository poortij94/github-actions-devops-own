

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "vm_private_ip" {
  description = "Private IP of Linux VM"
  value       = azurerm_network_interface.nic.private_ip_address
}

output "vm_public_ip" {
  description = "Public IP of Linux VM"
  value       = azurerm_public_ip.pip.ip_address
}
