# GCP Development Environment - Main Configuration

locals {
  environment = "dev"
  cloud       = "gcp"
}

# Network Module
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

# Compute Module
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

# Storage Module
module "storage" {
  source = "../../../modules/gcp/storage"

  environment       = local.environment
  project_id        = var.project_id
  bucket_name       = var.bucket_name
  location          = var.storage_location
  storage_class     = var.storage_class
  enable_versioning = var.enable_versioning
}

# Kubernetes Module (GKE) - Optional
module "kubernetes" {
  source = "../../../modules/gcp/kubernetes"
  count  = var.enable_kubernetes ? 1 : 0

  environment               = local.environment
  project_id                = var.project_id
  region                    = var.region
  cluster_name              = var.cluster_name
  kubernetes_version        = var.kubernetes_version
  vpc_name                  = module.network.vpc_name
  subnet_name               = module.network.private_subnet_names[0]
  regional                  = var.regional_cluster
  machine_type              = var.gke_machine_type
  node_count                = var.gke_node_count
  enable_autoscaling        = var.enable_autoscaling
  node_min_count            = var.node_min_count
  node_max_count            = var.node_max_count
  enable_workload_identity  = var.enable_workload_identity
  deletion_protection       = var.deletion_protection
}
