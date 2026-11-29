variable "aws_region" {
  description = "AWS region for StartTech infrastructure"
  type        = string
  default     = "eu-north-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the StartTech VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "frontend_bucket_name" {
  description = "Globally unique name for the StartTech frontend S3 bucket"
  type        = string
  default     = "starttech-frontend-bucket-091296770104-eu-north-1"
}
variable "alb_domain_name" {
  description = "DNS name of the backend Application Load Balancer. Leave empty until the ALB is created."
  type        = string
  default     = ""
}
