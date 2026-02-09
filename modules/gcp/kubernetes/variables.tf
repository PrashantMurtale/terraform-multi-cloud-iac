# GCP GKE Module - Input Variables

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region for regional cluster"
  type        = string
  default     = "us-central1"
}

variable "zones" {
  description = "List of zones for zonal cluster"
  type        = list(string)
  default     = ["us-central1-a"]
}

variable "regional" {
  description = "Create a regional cluster (true) or zonal cluster (false)"
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "Name of the GKE cluster"
  type        = string
  default     = "gke"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the GKE cluster"
  type        = string
  default     = "1.29"
}

# Network Configuration
variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "pods_range_name" {
  description = "Name of the secondary range for pods"
  type        = string
  default     = null
}

variable "services_range_name" {
  description = "Name of the secondary range for services"
  type        = string
  default     = null
}

# Private Cluster
variable "enable_private_nodes" {
  description = "Enable private nodes"
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "Enable private endpoint (no public IP for master)"
  type        = bool
  default     = false
}

variable "master_ipv4_cidr_block" {
  description = "CIDR block for master nodes (required for private clusters)"
  type        = string
  default     = "172.16.0.0/28"
}

variable "master_authorized_networks" {
  description = "List of authorized networks for master access"
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}

# Node Pool Configuration
variable "machine_type" {
  description = "Machine type for primary node pool"
  type        = string
  default     = "e2-medium"
}

variable "node_count" {
  description = "Number of nodes (when autoscaling disabled)"
  type        = number
  default     = 3
}

variable "enable_autoscaling" {
  description = "Enable cluster autoscaler"
  type        = bool
  default     = true
}

variable "node_min_count" {
  description = "Minimum number of nodes per zone"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum number of nodes per zone"
  type        = number
  default     = 5
}

variable "disk_size_gb" {
  description = "Disk size in GB for nodes"
  type        = number
  default     = 50
}

variable "disk_type" {
  description = "Disk type for nodes"
  type        = string
  default     = "pd-standard"
}

variable "image_type" {
  description = "Image type for nodes"
  type        = string
  default     = "COS_CONTAINERD"
}

variable "node_labels" {
  description = "Labels to apply to nodes"
  type        = map(string)
  default     = {}
}

variable "node_tags" {
  description = "Network tags for nodes"
  type        = list(string)
  default     = []
}

# Secondary Node Pool (optional)
variable "create_secondary_node_pool" {
  description = "Create a secondary node pool"
  type        = bool
  default     = false
}

variable "secondary_machine_type" {
  description = "Machine type for secondary node pool"
  type        = string
  default     = "e2-standard-4"
}

variable "secondary_node_count" {
  description = "Number of nodes in secondary pool"
  type        = number
  default     = 2
}

variable "secondary_node_min_count" {
  description = "Minimum nodes in secondary pool"
  type        = number
  default     = 0
}

variable "secondary_node_max_count" {
  description = "Maximum nodes in secondary pool"
  type        = number
  default     = 10
}

variable "secondary_node_labels" {
  description = "Labels for secondary nodes"
  type        = map(string)
  default     = {}
}

variable "secondary_node_taints" {
  description = "Taints for secondary nodes"
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = []
}

# Workload Identity
variable "enable_workload_identity" {
  description = "Enable Workload Identity"
  type        = bool
  default     = true
}

# Service Account
variable "service_account_email" {
  description = "Service account email for nodes"
  type        = string
  default     = null
}

variable "oauth_scopes" {
  description = "OAuth scopes for nodes"
  type        = list(string)
  default     = ["https://www.googleapis.com/auth/cloud-platform"]
}

# Add-ons
variable "enable_http_load_balancing" {
  description = "Enable HTTP load balancing addon"
  type        = bool
  default     = true
}

variable "enable_horizontal_pod_autoscaling" {
  description = "Enable horizontal pod autoscaling"
  type        = bool
  default     = true
}

variable "enable_network_policy" {
  description = "Enable network policy (Calico)"
  type        = bool
  default     = true
}

variable "enable_gce_pd_csi_driver" {
  description = "Enable GCE Persistent Disk CSI Driver"
  type        = bool
  default     = true
}

# Release channel
variable "release_channel" {
  description = "Release channel (UNSPECIFIED, RAPID, REGULAR, STABLE)"
  type        = string
  default     = "REGULAR"
}

# Security
variable "enable_secure_boot" {
  description = "Enable secure boot for nodes"
  type        = bool
  default     = true
}

# Maintenance
variable "maintenance_start_time" {
  description = "Start time for daily maintenance window (RFC3339)"
  type        = string
  default     = "03:00"
}

# Logging and Monitoring
variable "logging_components" {
  description = "GKE components to enable logging for"
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS", "WORKLOADS"]
}

variable "monitoring_components" {
  description = "GKE components to enable monitoring for"
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS"]
}

# Deletion protection
variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = true
}
