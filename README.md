# 🌐 Multi-Cloud Modular Infrastructure with Terraform

A comprehensive, user-friendly Terraform project supporting **AWS**, **Azure**, and **GCP** with reusable modules and environment-specific configurations.

![Terraform](https://img.shields.io/badge/Terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Azure](https://img.shields.io/badge/Azure-%230072C6.svg?style=for-the-badge&logo=microsoftazure&logoColor=white)
![GCP](https://img.shields.io/badge/GCP-%234285F4.svg?style=for-the-badge&logo=google-cloud&logoColor=white)

---

## 📁 Project Structure

```text
terraform-modular-iac/
├── environments/                        # Environment-specific configs by cloud
│   ├── aws/
│   │   ├── dev/
│   │   │   ├── main.tf                  # Core resources
│   │   │   ├── variables.tf             # Variable declarations
│   │   │   ├── provider.tf              # AWS provider config
│   │   │   ├── outputs.tf               # Output values
│   │   │   └── terraform.tfvars         # Dev variable values
│   │   ├── staging/                     # (same structure)
│   │   └── prod/                        # (same structure)
│   ├── azure/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── gcp/
│       ├── dev/
│       ├── staging/
│       └── prod/
├── modules/                             # Reusable modules by cloud
│   ├── aws/
│   │   ├── network/                     # VPC, Subnets, IGW, NAT
│   │   ├── compute/                     # EC2 Instances, Security Groups
│   │   ├── storage/                     # S3 Buckets
│   │   └── kubernetes/                  # EKS Cluster & Node Groups
│   ├── azure/
│   │   ├── network/                     # VNet, Subnets, NSG, NAT Gateway
│   │   ├── compute/                     # Virtual Machines, NICs
│   │   ├── storage/                     # Storage Accounts, Containers
│   │   └── kubernetes/                  # AKS Cluster & Node Pools
│   └── gcp/
│       ├── network/                     # VPC, Subnets, Firewall, Cloud NAT
│       ├── compute/                     # Compute Engine Instances
│       ├── storage/                     # Cloud Storage Buckets
│       └── kubernetes/                  # GKE Cluster & Node Pools
├── .gitignore
└── README.md
```

---

## 🚀 Quick Start

### Prerequisites

| Cloud | Requirements |
|-------|--------------|
| **AWS** | [AWS CLI](https://aws.amazon.com/cli/) configured, [Terraform](https://www.terraform.io/) >= 1.0 |
| **Azure** | [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/) (`az login`), [Terraform](https://www.terraform.io/) >= 1.0 |
| **GCP** | [gcloud CLI](https://cloud.google.com/sdk/) configured, [Terraform](https://www.terraform.io/) >= 1.0 |

### Deploy to Your Cloud

```bash
# 1. Choose your cloud and environment
cd environments/aws/dev      # or azure/dev, gcp/dev

# 2. Update terraform.tfvars with your values
#    - AWS: ami_id, bucket_name
#    - Azure: ssh_public_key, storage_account_name
#    - GCP: project_id, bucket_name

# 3. Initialize Terraform
terraform init

# 4. Review the plan
terraform plan

# 5. Apply the infrastructure
terraform apply

# 6. Destroy when done
terraform destroy
```

---

## ☁️ Cloud Comparison

### Resource Mapping

| Component | AWS | Azure | GCP |
|-----------|-----|-------|-----|
| **Network** | VPC | Virtual Network | VPC Network |
| **Subnet** | Subnet | Subnet | Subnetwork |
| **NAT** | NAT Gateway | NAT Gateway | Cloud NAT |
| **Firewall** | Security Group | NSG | Firewall Rules |
| **Compute** | EC2 Instance | Virtual Machine | Compute Instance |
| **Storage** | S3 Bucket | Storage Account | Cloud Storage |
| **Kubernetes** | EKS | AKS | GKE |

### Module Features

| Feature | AWS | Azure | GCP |
|---------|-----|-------|-----|
| Multi-AZ/Zone | ✅ | ✅ | ✅ |
| NAT Gateway | ✅ | ✅ | ✅ (Cloud NAT) |
| Instance Scaling | ✅ | ✅ | ✅ |
| Encrypted Storage | ✅ | ✅ | ✅ |
| Lifecycle Policies | ✅ | ✅ | ✅ |
| Versioning | ✅ | ✅ | ✅ |
| **Kubernetes** | ✅ EKS | ✅ AKS | ✅ GKE |
| Node Autoscaling | ✅ | ✅ | ✅ |
| Workload Identity | ✅ IRSA | ✅ Managed Identity | ✅ Workload Identity |

---

## 📦 Modules

### Network Module

Creates core networking infrastructure:

| AWS | Azure | GCP |
|-----|-------|-----|
| VPC | Virtual Network | VPC Network |
| Public/Private Subnets | Public/Private Subnets | Public/Private Subnetworks |
| Internet Gateway | - | - |
| NAT Gateway | NAT Gateway | Cloud Router + NAT |
| Route Tables | Route Tables | Routes |
| Security Groups | Network Security Groups | Firewall Rules |

### Compute Module

Creates virtual machine instances:

| AWS | Azure | GCP |
|-----|-------|-----|
| EC2 Instances | Linux VMs | Compute Engine |
| Security Groups | NICs + NSG | Network Tags |
| Key Pairs | SSH Keys | SSH Metadata |
| User Data | Custom Data | Startup Script |

### Storage Module

Creates object storage:

| AWS | Azure | GCP |
|-----|-------|-----|
| S3 Bucket | Storage Account | Cloud Storage Bucket |
| Versioning | Blob Versioning | Object Versioning |
| Encryption | SSE | Encryption |
| Lifecycle Rules | Management Policy | Lifecycle Rules |

### Kubernetes Module

Creates managed Kubernetes clusters:

| AWS (EKS) | Azure (AKS) | GCP (GKE) |
|-----------|-------------|-----------|
| EKS Cluster | AKS Cluster | GKE Cluster |
| Managed Node Groups | Node Pools | Node Pools |
| IRSA (Service Accounts) | Managed Identity | Workload Identity |
| OIDC Provider | Azure RBAC | Google IAM |
| Cluster Autoscaler | Cluster Autoscaler | Cluster Autoscaler |
| Control Plane Logging | Container Insights | Cloud Logging |

#### Kubernetes Features

| Feature | AWS | Azure | GCP |
|---------|-----|-------|-----|
| Managed Control Plane | ✅ | ✅ | ✅ |
| Node Autoscaling | ✅ | ✅ | ✅ |
| Private Cluster | ✅ | ✅ | ✅ |
| Network Policy | ✅ Calico | ✅ Azure/Calico | ✅ Calico |
| Ingress/Load Balancer | ✅ ALB/NLB | ✅ AGIC | ✅ GCE/GLB |
| Container Registry | ✅ ECR | ✅ ACR | ✅ Artifact Registry |

---

## 🔧 Environment Configuration

### Environment Differences

| Setting | Dev | Staging | Prod |
|---------|-----|---------|------|
| **NAT Gateway** | ❌ | ✅ | ✅ |
| **Instance Size** | Small | Medium | Large |
| **Instance Count** | 1 | 2 | 3 |
| **Availability Zones** | 2 | 2 | 3 |
| **Storage Lifecycle** | ❌ | ❌ | ✅ |
| **SSH Access** | Open | Internal | Internal |

### Instance Sizing by Cloud

| Environment | AWS | Azure | GCP |
|-------------|-----|-------|-----|
| **Dev** | t3.micro | Standard_B1s | e2-micro |
| **Staging** | t3.small | Standard_B2s | e2-small |
| **Prod** | t3.medium | Standard_D2s_v3 | e2-medium |

---

## 🔐 Security Best Practices

- ✅ **Encryption at rest** enabled for all storage
- ✅ **Public access blocked** by default for storage
- ✅ **SSH restricted** to internal IPs in staging/prod
- ✅ **Versioning enabled** for data protection
- ✅ **NAT Gateway** for private subnet internet access
- ✅ **Network segmentation** with public/private subnets

---

## 📝 Configuration Reference

### AWS Variables

```hcl
# terraform.tfvars
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]
ami_id               = "ami-0c55b159cbfafe1f0"
instance_type        = "t3.micro"
bucket_name          = "my-unique-bucket-name"

# Kubernetes (EKS) - Optional
enable_kubernetes    = true
cluster_name         = "eks"
kubernetes_version   = "1.29"
node_instance_types  = ["t3.medium"]
node_desired_size    = 2
node_min_size        = 1
node_max_size        = 5
```

### Azure Variables

```hcl
# terraform.tfvars
location             = "East US"
vnet_cidr            = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
vm_size              = "Standard_B1s"
ssh_public_key       = "ssh-rsa AAAA..."
storage_account_name = "myuniquestorageacct"

# Kubernetes (AKS) - Optional
enable_kubernetes    = true
cluster_name         = "aks"
kubernetes_version   = "1.29"
system_node_vm_size  = "Standard_D2s_v3"
system_node_count    = 2
enable_auto_scaling  = true
```

### GCP Variables

```hcl
# terraform.tfvars
project_id           = "your-gcp-project-id"
region               = "us-central1"
zones                = ["us-central1-a", "us-central1-b"]
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
machine_type         = "e2-micro"
bucket_name          = "my-unique-bucket-name"

# Kubernetes (GKE) - Optional
enable_kubernetes        = true
cluster_name             = "gke"
kubernetes_version       = "1.29"
gke_machine_type         = "e2-medium"
gke_node_count           = 2
enable_workload_identity = true
```

---

## 🗄️ Remote State (Recommended)

Configure remote state for team collaboration:

### AWS (S3)
```hcl
backend "s3" {
  bucket         = "terraform-state-bucket"
  key            = "aws/dev/terraform.tfstate"
  region         = "us-east-1"
  encrypt        = true
  dynamodb_table = "terraform-state-lock"
}
```

### Azure (Blob Storage)
```hcl
backend "azurerm" {
  resource_group_name  = "terraform-state-rg"
  storage_account_name = "tfstateaccount"
  container_name       = "tfstate"
  key                  = "azure/dev/terraform.tfstate"
}
```

### GCP (Cloud Storage)
```hcl
backend "gcs" {
  bucket = "terraform-state-bucket"
  prefix = "gcp/dev"
}
```

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

---

## 📄 License

MIT License - feel free to use and modify as needed.
