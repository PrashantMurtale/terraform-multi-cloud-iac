# GCP Compute Module - Input Variables

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}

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
  description = "List of zones to distribute instances across"
  type        = list(string)
  default     = ["us-central1-a", "us-central1-b"]
}

variable "instance_name" {
  description = "Name identifier for the instance"
  type        = string
  default     = "web"
}

variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnet_names" {
  description = "List of subnet names where instances can be launched"
  type        = list(string)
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

variable "boot_disk_size" {
  description = "Size of the boot disk in GB"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Type of the boot disk"
  type        = string
  default     = "pd-standard"
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP to the instance"
  type        = bool
  default     = true
}

variable "ssh_user" {
  description = "SSH username"
  type        = string
  default     = "admin"
}

variable "ssh_public_key" {
  description = "SSH public key for authentication"
  type        = string
  default     = null
}

variable "startup_script" {
  description = "Startup script for instance initialization"
  type        = string
  default     = null
}

variable "network_tags" {
  description = "Additional network tags for firewall rules"
  type        = list(string)
  default     = []
}

variable "metadata" {
  description = "Additional metadata for the instance"
  type        = map(string)
  default     = {}
}

variable "service_account_email" {
  description = "Service account email for the instance"
  type        = string
  default     = null
}

variable "service_account_scopes" {
  description = "Service account scopes"
  type        = list(string)
  default     = ["cloud-platform"]
}
