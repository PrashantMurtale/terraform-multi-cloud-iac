# GCP Development Environment - Outputs

output "vpc_name" {
  description = "The name of the VPC"
  value       = module.network.vpc_name
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.network.private_subnet_ids
}

output "instance_names" {
  description = "List of instance names"
  value       = module.compute.instance_names
}

output "instance_public_ips" {
  description = "List of public IPs"
  value       = module.compute.public_ips
}

output "bucket_name" {
  description = "The name of the bucket"
  value       = module.storage.bucket_name
}

output "bucket_url" {
  description = "The URL of the bucket"
  value       = module.storage.bucket_url
}

# Kubernetes Outputs
output "gke_cluster_name" {
  description = "The name of the GKE cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_name : null
}

output "gke_cluster_endpoint" {
  description = "The endpoint for the GKE cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_endpoint : null
  sensitive   = true
}

output "gke_kubeconfig_command" {
  description = "Command to get kubeconfig"
  value       = var.enable_kubernetes ? module.kubernetes[0].kubeconfig_command : null
}
