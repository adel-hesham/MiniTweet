output "vpc_id" {

  value       = module.vpc.vpc_id
  description = "vpc_id"
}

output "private_subnet_ids" {

  value       = module.vpc.private_subnet_ids
  description = "private subnets ids"
}

output "public_subnet_ids" {

  value       = module.vpc.public_subnet_ids
  description = "public subnets ids"
}


output "eks_nodes_private_ips" {
  value = module.eks.eks_nodes_private_ips
}


output "minitweet-db-endpoint" {
  value = module.rds.minitweet-db-endpoint
}

output "minitweet-db-address" {
  value = module.rds.minitweet-db-address
}
