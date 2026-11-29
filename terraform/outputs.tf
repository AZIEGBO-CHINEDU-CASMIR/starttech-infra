# Networking Outputs

output "vpc_id" {
  description = "StartTech VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = module.networking.nat_gateway_id
}

# EKS Outputs

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_arn" {
  description = "EKS cluster ARN"
  value       = module.eks.cluster_arn
}

output "eks_node_group_name" {
  description = "EKS managed node group name"
  value       = module.eks.node_group_name
}

output "eks_node_role_arn" {
  description = "EKS worker node IAM role ARN"
  value       = module.eks.node_role_arn
}

output "eks_cluster_security_group_id" {
  description = "EKS cluster security group ID"
  value       = module.eks.cluster_security_group_id
}

# Storage Outputs

output "frontend_bucket_name" {
  description = "Frontend S3 bucket name"
  value       = module.storage.bucket_name
}

output "frontend_bucket_arn" {
  description = "Frontend S3 bucket ARN"
  value       = module.storage.bucket_arn
}

# Redis Outputs

output "redis_primary_endpoint" {
  description = "Redis primary endpoint"
  value       = module.database.redis_primary_endpoint
}

output "redis_port" {
  description = "Redis connection port"
  value       = module.database.redis_port
}
# ECR Outputs
output "backend_ecr_repository_name" {
  description = "Backend ECR repository name"
  value       = module.ecr.repository_name
}

output "backend_ecr_repository_url" {
  description = "Backend ECR repository URL"
  value       = module.ecr.repository_url
}

output "backend_ecr_repository_arn" {
  description = "Backend ECR repository ARN"
  value       = module.ecr.repository_arn
}
# AWS Load Balancer Controller Outputs

output "load_balancer_controller_role_arn" {
  description = "IAM role ARN for AWS Load Balancer Controller"
  value       = module.eks.load_balancer_controller_role_arn
}

output "eks_oidc_provider_arn" {
  description = "EKS OIDC provider ARN"
  value       = module.eks.oidc_provider_arn
}

output "eks_oidc_provider_url" {
  description = "EKS OIDC provider URL"
  value       = module.eks.oidc_provider_url
}
# CloudFront Outputs

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = length(module.cdn) > 0 ? module.cdn[0].cloudfront_distribution_id : null
}

output "cloudfront_distribution_domain_name" {
  description = "CloudFront distribution domain name"
  value       = length(module.cdn) > 0 ? module.cdn[0].cloudfront_distribution_domain_name : null
}

output "cloudfront_distribution_arn" {
  description = "CloudFront distribution ARN"
  value       = length(module.cdn) > 0 ? module.cdn[0].cloudfront_distribution_arn : null
}
