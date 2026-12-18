output "eks_nodes_private_ips" {
  value = data.aws_instances.eks_nodes.private_ips
}

output "node-sg" {
  value = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
}

output "oidc_provider_url" {
  value = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

output "OIDC_url_issuer" {
  value = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

data "tls_certificate" "eks" {
  url = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

output "thumbprint_list" {
  value = [data.tls_certificate.eks.certificates[0].sha1_fingerprint]
}

output "OIDC_thumbprint" {
  value = data.tls_certificate.eks.certificates[0].sha1_fingerprint
}
output "cluster_endpoint" {
  value = aws_eks_cluster.main.endpoint
}
output "cluster_auth" {
  value = aws_eks_cluster.main.certificate_authority[0].data
}