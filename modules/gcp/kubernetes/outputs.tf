# GCP GKE Module - Outputs

output "cluster_id" {
  description = "The unique identifier of the cluster"
  value       = google_container_cluster.main.id
}

output "cluster_name" {
  description = "The name of the cluster"
  value       = google_container_cluster.main.name
}

output "cluster_location" {
  description = "The location of the cluster"
  value       = google_container_cluster.main.location
}

output "cluster_endpoint" {
  description = "The IP address of the cluster master"
  value       = google_container_cluster.main.endpoint
  sensitive   = true
}

output "cluster_ca_certificate" {
  description = "The public certificate for the cluster"
  value       = base64decode(google_container_cluster.main.master_auth[0].cluster_ca_certificate)
  sensitive   = true
}

output "cluster_master_version" {
  description = "The current version of the master"
  value       = google_container_cluster.main.master_version
}

output "primary_node_pool_id" {
  description = "The ID of the primary node pool"
  value       = google_container_node_pool.primary.id
}

output "primary_node_pool_name" {
  description = "The name of the primary node pool"
  value       = google_container_node_pool.primary.name
}

output "secondary_node_pool_id" {
  description = "The ID of the secondary node pool (if created)"
  value       = var.create_secondary_node_pool ? google_container_node_pool.secondary[0].id : null
}

output "workload_identity_pool" {
  description = "Workload Identity pool for the cluster"
  value       = var.enable_workload_identity ? "${var.project_id}.svc.id.goog" : null
}

# Kubeconfig helper
output "kubeconfig_command" {
  description = "Command to get kubeconfig for this cluster"
  value       = "gcloud container clusters get-credentials ${google_container_cluster.main.name} --region ${google_container_cluster.main.location} --project ${var.project_id}"
}

# Connect command with kubectl
output "kubectl_config" {
  description = "kubectl configuration for connecting to the cluster"
  value       = <<-EOT
    # Configure kubectl
    gcloud container clusters get-credentials ${google_container_cluster.main.name} \
      --region ${google_container_cluster.main.location} \
      --project ${var.project_id}
    
    # Verify connection
    kubectl cluster-info
  EOT
}
