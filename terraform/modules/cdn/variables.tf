variable "bucket_name" {
  description = "Frontend S3 bucket name"
  type        = string
}

variable "bucket_arn" {
  description = "Frontend S3 bucket ARN"
  type        = string
}

variable "bucket_regional_domain_name" {
  description = "Regional domain name of the frontend S3 bucket"
  type        = string
}

variable "alb_domain_name" {
  description = "DNS name of the backend Application Load Balancer"
  type        = string
}