# GCP Staging Environment - Variable Values

project_id = "your-gcp-project-id"
region     = "us-central1"
zones      = ["us-central1-a", "us-central1-b"]

public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.10.0/24", "10.1.20.0/24"]
enable_nat_gateway   = true
ssh_source_ranges    = ["10.0.0.0/8"]

instance_name    = "web"
machine_type     = "e2-small"
instance_count   = 2
boot_image       = "debian-cloud/debian-11"
assign_public_ip = true
ssh_user         = "admin"
ssh_public_key   = null

bucket_name       = "my-app-gcp-staging-bucket"
storage_location  = "US"
storage_class     = "STANDARD"
enable_versioning = true
