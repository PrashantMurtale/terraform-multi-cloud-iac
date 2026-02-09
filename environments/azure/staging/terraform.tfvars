# Azure Staging Environment - Variable Values

location = "East US"

vnet_cidr            = "10.1.0.0/16"
public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.10.0/24", "10.1.20.0/24"]
enable_nat_gateway   = true

instance_name    = "web"
vm_size          = "Standard_B2s"
instance_count   = 2
admin_username   = "azureuser"
ssh_public_key   = "ssh-rsa YOUR_PUBLIC_KEY_HERE"
assign_public_ip = true

storage_account_name = "myappazurestagingsa"
enable_versioning    = true
block_public_access  = true
containers           = ["data", "logs"]
