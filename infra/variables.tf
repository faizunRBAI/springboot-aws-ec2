variable "project_name" {
  description = "Branch-scoped project name used as resource prefix"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key registered on the EC2 key pair"
  type        = string
}

variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}
