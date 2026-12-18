variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}
variable "aws_lbc_chart_version" {
  type = string
}
variable "region" {
  description = "AWS region"
  type        = string
}
variable "vpc_id" {
  description = "vpc_id for lbc"
}
variable "oidc_provider_url" {
  description = "OIDC provider URL for the EKS cluster"
  type        = string
}
variable "thumbprint_list" {
  description = "Thumbprint list for the OIDC provider"
  type        = list(string)
}