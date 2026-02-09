# Azure Development Environment - Variable Values

location = "East US"

# Network Configuration
vnet_cidr            = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
enable_nat_gateway   = false

# Compute Configuration
instance_name    = "web"
vm_size          = "Standard_B1s"
instance_count   = 1
admin_username   = "azureuser"
ssh_public_key   = "ssh-rsa YOUR_PUBLIC_KEY_HERE" # Replace with your SSH key
assign_public_ip = true

# Storage Configuration
storage_account_name = "myappazuredevsa" # Must be globally unique, 3-24 chars
enable_versioning    = true
block_public_access  = true
containers           = ["data", "logs"]

# Kubernetes (AKS) Configuration
enable_kubernetes    = false # Set to true to create AKS cluster
cluster_name         = "aks"
kubernetes_version   = "1.29"
system_node_count    = 2
system_node_vm_size  = "Standard_D2s_v3"
enable_auto_scaling  = true
node_min_count       = 1
node_max_count       = 5
