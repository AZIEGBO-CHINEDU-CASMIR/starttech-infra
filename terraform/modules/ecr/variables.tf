variable "repository_name" {
  description = "Name of the backend ECR repository"
  type        = string
  default     = "starttech-backend-api"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}