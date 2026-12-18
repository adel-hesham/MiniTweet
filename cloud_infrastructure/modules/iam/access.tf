# Give your own IAM user/role admin access to the cluster

resource "aws_eks_access_entry" "admin" {
  region        = "us-east-1"
  cluster_name  = var.cluster_name
  principal_arn = aws_iam_role.admin.arn
  type          = "STANDARD"

}

resource "aws_eks_access_policy_association" "admin" {
  cluster_name  = var.cluster_name
  principal_arn = aws_eks_access_entry.admin.principal_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
}