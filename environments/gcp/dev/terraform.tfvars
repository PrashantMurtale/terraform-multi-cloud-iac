# GCP Development Environment - Variable Values

project_id = "your-gcp-project-id" # Replace with your GCP project ID
region     = "us-central1"
zones      = ["us-central1-a", "us-central1-b"]

# Network Configuration
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
enable_nat_gateway   = false
ssh_source_ranges    = ["0.0.0.0/0"]

# Compute Configuration
instance_name    = "web"
machine_type     = "e2-micro"
instance_count   = 1
boot_image       = "debian-cloud/debian-11"
assign_public_ip = true
ssh_user         = "admin"
ssh_public_key   = null # Set your SSH public key

# Storage Configuration
bucket_name       = "my-app-gcp-dev-bucket" # Must be globally unique
storage_location  = "US"
storage_class     = "STANDARD"
enable_versioning = true

# Kubernetes (GKE) Configuration
enable_kubernetes        = false # Set to true to create GKE cluster
cluster_name             = "gke"
kubernetes_version       = "1.29"
regional_cluster         = true
gke_machine_type         = "e2-medium"
gke_node_count           = 2
enable_autoscaling       = true
node_min_count           = 1
node_max_count           = 5
enable_workload_identity = true
deletion_protection      = false
