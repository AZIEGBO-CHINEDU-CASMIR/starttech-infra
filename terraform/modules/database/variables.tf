variable "redis_name" {
  description = "Name of the StartTech Redis cluster"
  type        = string
  default     = "starttech-redis"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for Redis"
  type        = list(string)
}

variable "eks_worker_security_group_id" {
  description = "Security group ID of the EKS worker nodes"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}
variable "vpc_id" {
  description = "VPC ID where Redis will be deployed"
  type        = string
}