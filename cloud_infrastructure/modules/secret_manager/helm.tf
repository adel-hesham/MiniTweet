resource "kubernetes_namespace_v1" "secrets_store_ns" {
  metadata {

    name = "secrets-store-driver"
  }
}




resource "helm_release" "secrets_store_csi" {
  name       = "csi-secrets-store"
  repository = "https://kubernetes-sigs.github.io/secrets-store-csi-driver/charts"
  chart      = "secrets-store-csi-driver"

  namespace = "secrets-store-driver"

  set = [
    {
      name  = "enableSecretRotation"
      value = "true"
    },
    {
      name  = "tokenRequests[0].audience"
      value = "sts.amazonaws.com"
    }
  ]
}

resource "helm_release" "secrets_store_csi_aws_provider" {
  name       = "secrets-provider-aws"
  repository = "https://aws.github.io/secrets-store-csi-driver-provider-aws"
  chart      = "secrets-store-csi-driver-provider-aws"

  namespace = "secrets-store-driver"
}

