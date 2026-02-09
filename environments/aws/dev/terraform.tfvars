# AWS Development Environment - Variable Values

# Network Configuration
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]
enable_nat_gateway   = false

# Compute Configuration
instance_name  = "web"
ami_id         = "ami-0c55b159cbfafe1f0" # Amazon Linux 2
instance_type  = "t3.micro"
instance_count = 1
key_name       = null

ingress_rules = [
  {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH access"
  },
  {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP access"
  }
]

# Storage Configuration
bucket_name         = "my-app-aws-dev-bucket" # Change to unique name
enable_versioning   = true
block_public_access = true

# Kubernetes (EKS) Configuration
enable_kubernetes    = false # Set to true to create EKS cluster
cluster_name         = "eks"
kubernetes_version   = "1.29"
node_instance_types  = ["t3.medium"]
node_desired_size    = 2
node_min_size        = 1
node_max_size        = 5
enable_irsa          = true
