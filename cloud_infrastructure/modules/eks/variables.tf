variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.35"
}
variable "node_instance_types" {
  description = "EC2 instance types for the node group"
  type        = list(string)
  default     = ["c7i-flex.large"]
}
variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 4
}
variable "private_subnet_ids" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "environment" {
  description = "Environment name"
  type        = string
}
variable "cluster_role_arn" {
  description = "ARN of the role for the EKS cluster"
  type        = string
}
variable "nodes_role_arn" {
  description = "ARN of the role for the EKS worker nodes"
  type        = string
}
