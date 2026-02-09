# AWS Production Environment - Variable Values

vpc_cidr             = "10.2.0.0/16"
public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
private_subnet_cidrs = ["10.2.10.0/24", "10.2.20.0/24", "10.2.30.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b", "us-east-1c"]
enable_nat_gateway   = true

instance_name  = "web"
ami_id         = "ami-0c55b159cbfafe1f0"
instance_type  = "t3.medium"
instance_count = 3
key_name       = null

ingress_rules = [
  {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
    description = "SSH (internal only)"
  },
  {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP"
  },
  {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS"
  }
]

bucket_name         = "my-app-aws-prod-bucket"
enable_versioning   = true
block_public_access = true

lifecycle_rules = [
  {
    id              = "archive-logs"
    enabled         = true
    prefix          = "logs/"
    expiration_days = 365
    transitions = [
      { days = 30, storage_class = "STANDARD_IA" },
      { days = 90, storage_class = "GLACIER" }
    ]
  }
]
