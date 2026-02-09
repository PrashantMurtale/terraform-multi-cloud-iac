# GCP Compute Module - Outputs

output "instance_ids" {
  description = "List of instance IDs"
  value       = google_compute_instance.main[*].instance_id
}

output "instance_names" {
  description = "List of instance names"
  value       = google_compute_instance.main[*].name
}

output "instance_self_links" {
  description = "List of instance self links"
  value       = google_compute_instance.main[*].self_link
}

output "public_ips" {
  description = "List of public IP addresses (if assigned)"
  value       = var.assign_public_ip ? [for i in google_compute_instance.main : i.network_interface[0].access_config[0].nat_ip] : []
}

output "private_ips" {
  description = "List of private IP addresses"
  value       = google_compute_instance.main[*].network_interface[0].network_ip
}
