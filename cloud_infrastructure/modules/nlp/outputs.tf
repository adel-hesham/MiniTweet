output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.eks.arn
}

output "oidc_provider" {
  value = replace(var.oidc_provider_url, "https://", "")
}
