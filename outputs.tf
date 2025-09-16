output "vm_id" {
  description = "ID of the Azure VM"
  value       = module.vm.vm_id
}

output "vm_public_ip" {
  description = "Public IP of the VM"
  value       = module.vm.public_ip
}

output "ssh_command" {
  description = "Convenient SSH command to connect (password auth enabled)"
  value       = "ssh ${var.default_username}@${module.vm.public_ip}"
}