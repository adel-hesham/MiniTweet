module "vpc" {
    source = "../modules/vpc"
    vpc_cidr = var.vpc_cidr
    environment = var.environment
    vpc_name = var.vpc_name
    cluster_name = var.cluster_name
}
module "iam" {
    source = "../modules/iam"
    cluster_name = var.cluster_name
    vpc_id = module.vpc.vpc_id
}

module "eks" {
    source = "../modules/eks"
    cluster_role_arn = module.iam.cluster_role_arn
    cluster_name = var.cluster_name
    region = var.region
    public_subnet_ids = module.vpc.public_subnet_ids
    private_subnet_ids = module.vpc.private_subnet_ids
    environment = var.environment
    nodes_role_arn = module.iam.nodes_role_arn
}

module "nlp" {
  source = "../modules/nlp"
  cluster_name = var.cluster_name
  region = var.region
  aws_lbc_chart_version = "1.13.4"
  vpc_id = module.vpc.vpc_id
  oidc_provider_url = module.eks.oidc_provider_url
  thumbprint_list = module.eks.thumbprint_list
}

module "rds" {
  source = "../modules/rds"
  availability_zone = "us-east-1a"
  subnet_ids = module.vpc.private_subnet_ids
  environment = var.environment
  vpc_id = module.vpc.vpc_id
  node_sg = module.eks.node-sg
}