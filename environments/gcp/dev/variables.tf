# GCP Development Environment - Variables

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region for resources"
  type        = string
  default     = "us-central1"
}

variable "zones" {
  description = "List of zones for compute resources"
  type        = list(string)
  default     = ["us-central1-a", "us-central1-b"]
}

# Network Variables
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Whether to create Cloud NAT"
  type        = bool
  default     = false
}

variable "ssh_source_ranges" {
  description = "Source IP ranges for SSH access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# Compute Variables
variable "instance_name" {
  description = "Name identifier for the instance"
  type        = string
  default     = "web"
}

variable "machine_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-micro"
}

variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "boot_image" {
  description = "Boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = true
}

variable "ssh_user" {
  description = "SSH username"
  type        = string
  default     = "admin"
}

variable "ssh_public_key" {
  description = "SSH public key"
  type        = string
  default     = null
}

# Storage Variables
variable "bucket_name" {
  description = "Name of the Cloud Storage bucket (globally unique)"
  type        = string
}

variable "storage_location" {
  description = "Location for the bucket"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "Storage class for the bucket"
  type        = string
  default     = "STANDARD"
}

variable "enable_versioning" {
  description = "Enable object versioning"
  type        = bool
  default     = true
}

# Kubernetes (GKE) Variables
variable "enable_kubernetes" {
  description = "Enable GKE cluster creation"
  type        = bool
  default     = false
}

variable "cluster_name" {
  description = "Name of the GKE cluster"
  type        = string
  default     = "gke"
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.29"
}

variable "regional_cluster" {
  description = "Create a regional cluster (true) or zonal (false)"
  type        = bool
  default     = true
}

variable "gke_machine_type" {
  description = "Machine type for GKE nodes"
  type        = string
  default     = "e2-medium"
}

variable "gke_node_count" {
  description = "Number of nodes per zone"
  type        = number
  default     = 2
}

variable "enable_autoscaling" {
  description = "Enable cluster autoscaler"
  type        = bool
  default     = true
}

variable "node_min_count" {
  description = "Minimum nodes per zone"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum nodes per zone"
  type        = number
  default     = 5
}

variable "enable_workload_identity" {
  description = "Enable Workload Identity"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}
