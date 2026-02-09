# Azure Production Environment - Variable Values

location = "East US"

vnet_cidr            = "10.2.0.0/16"
public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
private_subnet_cidrs = ["10.2.10.0/24", "10.2.20.0/24", "10.2.30.0/24"]
enable_nat_gateway   = true

instance_name    = "web"
vm_size          = "Standard_D2s_v3"
instance_count   = 3
admin_username   = "azureuser"
ssh_public_key   = "ssh-rsa YOUR_PUBLIC_KEY_HERE"
assign_public_ip = true

storage_account_name = "myappazureprodsa"
replication_type     = "GRS"
enable_versioning    = true
block_public_access  = true
containers           = ["data", "logs", "backups"]

lifecycle_rules = [
  {
    name                       = "archive-logs"
    enabled                    = true
    prefix_match               = ["logs/"]
    tier_to_cool_after_days    = 30
    tier_to_archive_after_days = 90
    delete_after_days          = 365
  }
]
