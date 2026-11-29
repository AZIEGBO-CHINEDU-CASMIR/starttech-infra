terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }

    tls = {
      source  = "hashicorp/tls"
      version = ">= 4.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "StartTech"
      Environment = "production"
      ManagedBy   = "Terraform"
    }
  }
}


# 1. Networking Module
module "networking" {
  source = "./modules/networking"

  vpc_name                = "starttech-vpc"
  vpc_cidr                = var.vpc_cidr
  cluster_name            = "starttech-cluster"
  availability_zone_count = 2
}

# 2. EKS Module
module "eks" {
  source = "./modules/eks"

  cluster_name       = "starttech-cluster"
  node_group_name    = "starttech-node-group"
  kubernetes_version = "1.34"

  private_subnet_ids = module.networking.private_subnet_ids

  instance_types = ["t3.medium"]

  desired_size = 2
  min_size     = 2
  max_size     = 3
}

# 3. Storage Module
module "storage" {
  source = "./modules/storage"

  bucket_name = var.frontend_bucket_name
  environment = "production"
}

# 4. Database Module - Redis
module "database" {
  source = "./modules/database"

  redis_name = "starttech-redis"

  vpc_id                       = module.networking.vpc_id
  private_subnet_ids           = module.networking.private_subnet_ids
  eks_worker_security_group_id = module.eks.cluster_security_group_id

  environment = "production"
}
# 5. ECR Module - Backend Docker Repository
module "ecr" {
  source = "./modules/ecr"

  repository_name = "starttech-backend-api"
  environment     = "production"
}
# 6. CDN Module - CloudFront for Frontend and Backend
module "cdn" {
  count  = var.alb_domain_name != "" ? 1 : 0
  source = "./modules/cdn"

  bucket_name                 = module.storage.bucket_name
  bucket_arn                  = module.storage.bucket_arn
  bucket_regional_domain_name = module.storage.bucket_regional_domain_name

  alb_domain_name = var.alb_domain_name
}
