variable "vpc_id" {
  description = "ID of the VPC where the Internet Gateway will be attached"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}
