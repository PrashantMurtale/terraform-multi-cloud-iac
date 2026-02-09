# AWS Production Environment - Main Configuration

locals {
  environment = "prod"
  cloud       = "aws"
}

module "network" {
  source = "../../../modules/aws/network"

  environment          = local.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
}

module "compute" {
  source = "../../../modules/aws/compute"

  environment    = local.environment
  instance_name  = var.instance_name
  vpc_id         = module.network.vpc_id
  subnet_ids     = module.network.public_subnet_ids
  ami_id         = var.ami_id
  instance_type  = var.instance_type
  instance_count = var.instance_count
  key_name       = var.key_name
  ingress_rules  = var.ingress_rules
}

module "storage" {
  source = "../../../modules/aws/storage"

  environment         = local.environment
  bucket_name         = var.bucket_name
  enable_versioning   = var.enable_versioning
  block_public_access = var.block_public_access
  lifecycle_rules     = var.lifecycle_rules
}
