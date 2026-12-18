resource "kubernetes_service_account_v1" "aws_lbc" {
  metadata {
    name      = "aws-load-balancer-controller"
    namespace = "kube-system"

    annotations = {
      "eks.amazonaws.com/role-arn" = aws_iam_role.aws_lbc.arn
    }
  }

  depends_on = [
    aws_iam_role_policy_attachment.aws_lbc
  ]
}