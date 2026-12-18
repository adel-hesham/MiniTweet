variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
}
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}
variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "db_username" {
  description = "Username for the RDS database"
  type        = string
}
variable "db_password" {
  description = "Password for the RDS database"
  type        = string
}
variable "db_name" {
  description = "Name of the RDS database"
  type        = string
}
variable "rabbitmq_username" {
  description = "Username for RabbitMQ"
  type        = string
}
variable "rabbitmq_password" {
  description = "Password for RabbitMQ"
  type        = string
}
variable "jwt_secret" {
  description = "Secret key for JWT"
  type        = string
}