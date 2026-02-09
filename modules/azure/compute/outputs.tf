# Azure Compute Module - Outputs

output "vm_ids" {
  description = "List of IDs of the Virtual Machines"
  value       = azurerm_linux_virtual_machine.main[*].id
}

output "vm_names" {
  description = "List of names of the Virtual Machines"
  value       = azurerm_linux_virtual_machine.main[*].name
}

output "public_ips" {
  description = "List of public IP addresses (if assigned)"
  value       = var.assign_public_ip ? azurerm_public_ip.main[*].ip_address : []
}

output "private_ips" {
  description = "List of private IP addresses"
  value       = azurerm_network_interface.main[*].private_ip_address
}

output "network_interface_ids" {
  description = "List of network interface IDs"
  value       = azurerm_network_interface.main[*].id
}
