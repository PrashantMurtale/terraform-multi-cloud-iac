# GCP Production Environment - Main Configuration

locals {
  environment = "prod"
  cloud       = "gcp"
}

module "network" {
  source = "../../../modules/gcp/network"

  environment          = local.environment
  project_id           = var.project_id
  region               = var.region
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = var.enable_nat_gateway
  ssh_source_ranges    = var.ssh_source_ranges
}

module "compute" {
  source = "../../../modules/gcp/compute"

  environment      = local.environment
  project_id       = var.project_id
  region           = var.region
  zones            = var.zones
  instance_name    = var.instance_name
  vpc_name         = module.network.vpc_name
  subnet_names     = module.network.public_subnet_names
  machine_type     = var.machine_type
  instance_count   = var.instance_count
  boot_image       = var.boot_image
  assign_public_ip = var.assign_public_ip
  ssh_user         = var.ssh_user
  ssh_public_key   = var.ssh_public_key
}

module "storage" {
  source = "../../../modules/gcp/storage"

  environment       = local.environment
  project_id        = var.project_id
  bucket_name       = var.bucket_name
  location          = var.storage_location
  storage_class     = var.storage_class
  enable_versioning = var.enable_versioning
  lifecycle_rules   = var.lifecycle_rules
}
