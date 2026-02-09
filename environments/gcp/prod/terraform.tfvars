# GCP Production Environment - Variable Values

project_id = "your-gcp-project-id"
region     = "us-central1"
zones      = ["us-central1-a", "us-central1-b", "us-central1-c"]

public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
private_subnet_cidrs = ["10.2.10.0/24", "10.2.20.0/24", "10.2.30.0/24"]
enable_nat_gateway   = true
ssh_source_ranges    = ["10.0.0.0/8"]

instance_name    = "web"
machine_type     = "e2-medium"
instance_count   = 3
boot_image       = "debian-cloud/debian-11"
assign_public_ip = true
ssh_user         = "admin"
ssh_public_key   = null

bucket_name       = "my-app-gcp-prod-bucket"
storage_location  = "US"
storage_class     = "STANDARD"
enable_versioning = true

lifecycle_rules = [
  {
    action_type          = "SetStorageClass"
    action_storage_class = "NEARLINE"
    condition_age        = 30
  },
  {
    action_type          = "SetStorageClass"
    action_storage_class = "COLDLINE"
    condition_age        = 90
  },
  {
    action_type   = "Delete"
    condition_age = 365
  }
]
