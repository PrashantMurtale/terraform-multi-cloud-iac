# AWS Development Environment - Outputs

# Network Outputs
output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.network.private_subnet_ids
}

# Compute Outputs
output "instance_ids" {
  description = "List of EC2 instance IDs"
  value       = module.compute.instance_ids
}

output "instance_public_ips" {
  description = "List of public IPs of EC2 instances"
  value       = module.compute.instance_public_ips
}

# Storage Outputs
output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = module.storage.bucket_id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket"
  value       = module.storage.bucket_arn
}

# Kubernetes Outputs
output "eks_cluster_name" {
  description = "The name of the EKS cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_name : null
}

output "eks_cluster_endpoint" {
  description = "The endpoint for the EKS cluster"
  value       = var.enable_kubernetes ? module.kubernetes[0].cluster_endpoint : null
}

output "eks_kubeconfig_command" {
  description = "Command to update kubeconfig"
  value       = var.enable_kubernetes ? module.kubernetes[0].kubeconfig_command : null
}
