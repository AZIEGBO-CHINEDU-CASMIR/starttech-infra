output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.starttech.name
}

output "cluster_endpoint" {
  description = "Endpoint of the EKS cluster"
  value       = aws_eks_cluster.starttech.endpoint
}

output "cluster_arn" {
  description = "ARN of the EKS cluster"
  value       = aws_eks_cluster.starttech.arn
}

output "node_group_name" {
  description = "Name of the EKS managed node group"
  value       = aws_eks_node_group.starttech.node_group_name
}

output "node_role_arn" {
  description = "IAM role ARN for worker nodes"
  value       = aws_iam_role.node.arn
}
output "cluster_security_group_id" {
  description = "EKS cluster security group ID for application access"
  value       = aws_eks_cluster.starttech.vpc_config[0].cluster_security_group_id
}
output "oidc_provider_arn" {
  description = "ARN of the EKS IAM OIDC provider"
  value       = aws_iam_openid_connect_provider.eks.arn
}

output "oidc_provider_url" {
  description = "URL of the EKS OIDC identity provider"
  value       = aws_iam_openid_connect_provider.eks.url
}
output "load_balancer_controller_role_arn" {
  description = "IAM role ARN for AWS Load Balancer Controller"
  value       = aws_iam_role.load_balancer_controller.arn
}