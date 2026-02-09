# Azure AKS Module - Input Variables

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "aks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the AKS cluster"
  type        = string
  default     = "1.29"
}

variable "subnet_id" {
  description = "Subnet ID for the AKS nodes"
  type        = string
}

# System Node Pool
variable "system_node_count" {
  description = "Number of nodes in the system node pool"
  type        = number
  default     = 2
}

variable "system_node_vm_size" {
  description = "VM size for system node pool"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "node_disk_size" {
  description = "OS disk size in GB for nodes"
  type        = number
  default     = 50
}

variable "node_disk_type" {
  description = "OS disk type for nodes"
  type        = string
  default     = "Managed"
}

variable "max_pods_per_node" {
  description = "Maximum number of pods per node"
  type        = number
  default     = 110
}

variable "enable_auto_scaling" {
  description = "Enable cluster autoscaler"
  type        = bool
  default     = true
}

variable "node_min_count" {
  description = "Minimum number of nodes (when autoscaling enabled)"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum number of nodes (when autoscaling enabled)"
  type        = number
  default     = 5
}

variable "node_labels" {
  description = "Labels to apply to system nodes"
  type        = map(string)
  default     = {}
}

# User Node Pool (optional)
variable "create_user_node_pool" {
  description = "Create an additional user node pool"
  type        = bool
  default     = false
}

variable "user_node_count" {
  description = "Number of nodes in the user node pool"
  type        = number
  default     = 2
}

variable "user_node_vm_size" {
  description = "VM size for user node pool"
  type        = string
  default     = "Standard_D4s_v3"
}

variable "user_node_min_count" {
  description = "Minimum number of user nodes (when autoscaling enabled)"
  type        = number
  default     = 1
}

variable "user_node_max_count" {
  description = "Maximum number of user nodes (when autoscaling enabled)"
  type        = number
  default     = 10
}

variable "user_node_labels" {
  description = "Labels to apply to user nodes"
  type        = map(string)
  default     = {}
}

variable "user_node_taints" {
  description = "Taints to apply to user nodes"
  type        = list(string)
  default     = []
}

# Network Configuration
variable "network_plugin" {
  description = "Network plugin for AKS (azure or kubenet)"
  type        = string
  default     = "azure"
}

variable "network_policy" {
  description = "Network policy provider (azure, calico, or null)"
  type        = string
  default     = "azure"
}

variable "load_balancer_sku" {
  description = "Load balancer SKU"
  type        = string
  default     = "standard"
}

variable "service_cidr" {
  description = "CIDR for Kubernetes services"
  type        = string
  default     = "10.100.0.0/16"
}

variable "dns_service_ip" {
  description = "IP address for kube-dns service"
  type        = string
  default     = "10.100.0.10"
}

# Azure AD Integration
variable "enable_azure_rbac" {
  description = "Enable Azure RBAC for Kubernetes authorization"
  type        = bool
  default     = false
}

variable "admin_group_object_ids" {
  description = "List of Azure AD group object IDs for cluster admins"
  type        = list(string)
  default     = []
}

# Monitoring
variable "enable_oms_agent" {
  description = "Enable OMS agent for Container Insights"
  type        = bool
  default     = false
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics workspace ID for monitoring"
  type        = string
  default     = null
}

# Add-ons
variable "enable_secret_store_csi_driver" {
  description = "Enable Key Vault secrets provider"
  type        = bool
  default     = false
}

variable "automatic_channel_upgrade" {
  description = "Automatic channel upgrade (none, patch, rapid, stable)"
  type        = string
  default     = "patch"
}

variable "maintenance_window" {
  description = "Maintenance window configuration"
  type = object({
    day   = string
    hours = list(number)
  })
  default = null
}

# ACR Integration
variable "acr_id" {
  description = "Azure Container Registry ID for pull access"
  type        = string
  default     = null
}
