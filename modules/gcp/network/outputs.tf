# GCP Network Module - Outputs

output "vpc_id" {
  description = "The ID of the VPC"
  value       = google_compute_network.main.id
}

output "vpc_name" {
  description = "The name of the VPC"
  value       = google_compute_network.main.name
}

output "vpc_self_link" {
  description = "The self link of the VPC"
  value       = google_compute_network.main.self_link
}

output "public_subnet_ids" {
  description = "List of IDs of public subnets"
  value       = google_compute_subnetwork.public[*].id
}

output "public_subnet_names" {
  description = "List of names of public subnets"
  value       = google_compute_subnetwork.public[*].name
}

output "private_subnet_ids" {
  description = "List of IDs of private subnets"
  value       = google_compute_subnetwork.private[*].id
}

output "private_subnet_names" {
  description = "List of names of private subnets"
  value       = google_compute_subnetwork.private[*].name
}

output "nat_router_name" {
  description = "The name of the Cloud Router (if NAT enabled)"
  value       = var.enable_nat_gateway ? google_compute_router.main[0].name : null
}
