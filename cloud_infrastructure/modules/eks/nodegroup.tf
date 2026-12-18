resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.cluster_name}-${var.environment}-nodes"
  node_role_arn   = var.nodes_role_arn

  # ALWAYS private subnets for nodes
  subnet_ids     = var.private_subnet_ids
  instance_types = var.node_instance_types

  scaling_config {
    desired_size = var.node_desired_size
    min_size     = var.node_min_size
    max_size     = var.node_max_size
  }

  update_config {
    max_unavailable = 1 # during updates, max 1 node down at a time
  }

  # Use EKS-optimized Amazon Linux 2 AMI
  ami_type      = "AL2023_x86_64_STANDARD"
  capacity_type = "ON_DEMAND" # or SPOT for cost savings in dev
  disk_size     = 20          # GB per node

  labels = {
    environment = var.environment
    role        = "worker"
  }
}

data "aws_instances" "eks_nodes" {
  filter {
    name   = "tag:eks:cluster-name"
    values = [aws_eks_cluster.main.name]
  }

  filter {
    name   = "instance-state-name"
    values = ["running"]
  }
}

