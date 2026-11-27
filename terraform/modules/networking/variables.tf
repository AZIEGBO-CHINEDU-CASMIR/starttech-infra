variable "vpc_name" {
  description = "Name of the StartTech VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the StartTech VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "cluster_name" {
  description = "EKS cluster name used for subnet tagging"
  type        = string
}

variable "availability_zone_count" {
  description = "Number of Availability Zones"
  type        = number
  default     = 2
}
