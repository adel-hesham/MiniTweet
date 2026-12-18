variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}
variable "vpc_id" {
  description = "VPC ID where the EKS cluster will be deployed"
  type        = string
}