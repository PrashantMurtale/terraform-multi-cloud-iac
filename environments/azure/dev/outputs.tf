# Azure Development Environment - Outputs

output "resource_group_name" {
  description = "The name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_id" {
  description = "The ID of the VNet"
  value       = module.network.vnet_id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "vm_ids" {
  description = "List of VM IDs"
  value       = module.compute.vm_ids
}

output "vm_public_ips" {
  description = "List of public IPs"
  value       = module.compute.public_ips
}

output "storage_account_name" {
  description = "The name of the storage account"
  value       = module.storage.storage_account_name
}

output "primary_blob_endpoint" {
  description = "The primary blob endpoint"
  value       = module.storage.primary_blob_endpoint
}

# Kubernetes Outputs
output "aks_cluster_name" {
  description = "The name of the AKS cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_name : null
}

output "aks_cluster_fqdn" {
  description = "The FQDN of the AKS cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_fqdn : null
}

output "aks_kubeconfig_command" {
  description = "Command to get kubeconfig"
  value       = var.enable_kubernetes ? module.kubernetes[0].kubeconfig_command : null
}
