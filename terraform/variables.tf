variable "project_name" {
  type        = string
  description = "The name of the project."
}

variable "region" {
  type        = string
  description = "The region where resources will be created."
}

variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the VPC."
}

variable "instance_type" {
  type        = string
  description = "The instance type for the server."
}

variable "keypair_name" {
  type        = string
  description = "The name of the SSH key pair to use for EC2 instances."
  default     = "deployer-key"
}