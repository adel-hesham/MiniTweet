variable "oidc_provider" {
  description = "ARN of the OIDC provider for the EKS cluster"
  type        = string
}
variable "oidc_provider_arn" {
  description = "ARN of the OIDC provider for the EKS cluster"
  type        = string
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "admin"
}
variable "db_engine" {
  description = "Database engine"
  type        = string
}
variable "db_engine_version" {
  description = "Database engine version"
  type        = string
}
variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_port" {
  description = "Database port"
  type        = number
}
variable "db_url" {
  description = "Database URL"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
}

variable "rabbitmq_username" {
  description = "RabbitMQ username"
  type        = string
}

variable "rabbitmq_password" {
  description = "RabbitMQ password"
  type        = string
}

variable "jwt_secret" {
  description = "JWT secret"
  type        = string
}

