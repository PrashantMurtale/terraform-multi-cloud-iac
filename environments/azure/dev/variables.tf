# Azure Development Environment - Variables

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

# Network Variables
variable "vnet_cidr" {
  description = "CIDR block for the VNet"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Whether to create a NAT Gateway"
  type        = bool
  default     = false
}

# Compute Variables
variable "instance_name" {
  description = "Name identifier for the VM"
  type        = string
  default     = "web"
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s"
}

variable "instance_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 1
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for authentication"
  type        = string
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = true
}

# Storage Variables
variable "storage_account_name" {
  description = "Name of the storage account (globally unique)"
  type        = string
}

variable "enable_versioning" {
  description = "Enable blob versioning"
  type        = bool
  default     = true
}

variable "block_public_access" {
  description = "Block public access to storage"
  type        = bool
  default     = true
}

variable "containers" {
  description = "List of blob containers to create"
  type        = list(string)
  default     = ["data"]
}

# Kubernetes (AKS) Variables
variable "enable_kubernetes" {
  description = "Enable AKS cluster creation"
  type        = bool
  default     = false
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "aks"
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.29"
}

variable "system_node_count" {
  description = "Number of nodes in system node pool"
  type        = number
  default     = 2
}

variable "system_node_vm_size" {
  description = "VM size for system nodes"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "enable_auto_scaling" {
  description = "Enable cluster autoscaler"
  type        = bool
  default     = true
}

variable "node_min_count" {
  description = "Minimum number of nodes"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum number of nodes"
  type        = number
  default     = 5
}
