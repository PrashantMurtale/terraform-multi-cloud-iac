# Azure Production Environment - Main Configuration

locals {
  environment = "prod"
  cloud       = "azure"
}

resource "azurerm_resource_group" "main" {
  name     = "${local.environment}-rg"
  location = var.location

  tags = {
    Environment = local.environment
  }
}

module "network" {
  source = "../../../modules/azure/network"

  environment          = local.environment
  location             = var.location
  resource_group_name  = azurerm_resource_group.main.name
  vnet_cidr            = var.vnet_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = var.enable_nat_gateway
}

module "compute" {
  source = "../../../modules/azure/compute"

  environment               = local.environment
  location                  = var.location
  resource_group_name       = azurerm_resource_group.main.name
  instance_name             = var.instance_name
  subnet_ids                = module.network.public_subnet_ids
  vm_size                   = var.vm_size
  instance_count            = var.instance_count
  admin_username            = var.admin_username
  ssh_public_key            = var.ssh_public_key
  assign_public_ip          = var.assign_public_ip
  network_security_group_id = module.network.public_nsg_id
}

module "storage" {
  source = "../../../modules/azure/storage"

  environment          = local.environment
  location             = var.location
  resource_group_name  = azurerm_resource_group.main.name
  storage_account_name = var.storage_account_name
  replication_type     = var.replication_type
  enable_versioning    = var.enable_versioning
  block_public_access  = var.block_public_access
  containers           = var.containers
  lifecycle_rules      = var.lifecycle_rules
}
