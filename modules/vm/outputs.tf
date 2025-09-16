output "vm_id" {
  description = "ID of the Azure VM"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "public_ip" {
  description = "Public IP of the Azure VM"
  value       = azurerm_public_ip.pip.ip_address
}

output "nsg_id" {
  description = "Network Security Group ID associated with the subnet"
  value       = azurerm_network_security_group.nsg.id
}