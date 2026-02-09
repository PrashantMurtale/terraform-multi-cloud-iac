# Azure Compute Module - Input Variables

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "instance_name" {
  description = "Name identifier for the VM"
  type        = string
  default     = "web"
}

variable "subnet_ids" {
  description = "List of subnet IDs where VMs can be launched"
  type        = list(string)
}

variable "vm_size" {
  description = "The Azure VM size"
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
  description = "Whether to assign a public IP to the VM"
  type        = bool
  default     = true
}

variable "os_disk_type" {
  description = "Type of managed disk for the OS"
  type        = string
  default     = "Standard_LRS"
}

variable "os_disk_size" {
  description = "Size of the OS disk in GB"
  type        = number
  default     = 30
}

variable "image_publisher" {
  description = "Publisher of the VM image"
  type        = string
  default     = "Canonical"
}

variable "image_offer" {
  description = "Offer of the VM image"
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  description = "SKU of the VM image"
  type        = string
  default     = "22_04-lts"
}

variable "image_version" {
  description = "Version of the VM image"
  type        = string
  default     = "latest"
}

variable "custom_data" {
  description = "Custom data script for VM initialization"
  type        = string
  default     = null
}

variable "network_security_group_id" {
  description = "ID of the NSG to associate with NICs"
  type        = string
  default     = null
}
