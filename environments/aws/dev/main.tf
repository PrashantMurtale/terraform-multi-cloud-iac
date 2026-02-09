# AWS Development Environment - Main Configuration

locals {
  environment = "dev"
  cloud       = "aws"
}

# Network Module
module "network" {
  source = "../../../modules/aws/network"

  environment          = local.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
}

# Compute Module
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

# Storage Module
module "storage" {
  source = "../../../modules/aws/storage"

  environment         = local.environment
  bucket_name         = var.bucket_name
  enable_versioning   = var.enable_versioning
  block_public_access = var.block_public_access
}

# Kubernetes Module (EKS) - Optional
module "kubernetes" {
  source = "../../../modules/aws/kubernetes"
  count  = var.enable_kubernetes ? 1 : 0

  environment         = local.environment
  cluster_name        = var.cluster_name
  kubernetes_version  = var.kubernetes_version
  vpc_id              = module.network.vpc_id
  subnet_ids          = module.network.private_subnet_ids
  node_instance_types = var.node_instance_types
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  enable_irsa         = var.enable_irsa
}
