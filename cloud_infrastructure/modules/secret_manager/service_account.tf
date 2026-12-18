resource "kubernetes_service_account_v1" "backend" {
  metadata {
    name      = "secrets-sa"
    namespace = "${var.environment}"

    annotations = {
      "eks.amazonaws.com/role-arn" = aws_iam_role.app_secret.arn
    }
  }
}



