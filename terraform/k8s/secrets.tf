resource "kubernetes_secret_v1" "example" {
  metadata {
    name      = "onepassword-sa-token"
    namespace = "external-secrets"
  }

  data = {
    token = var.onepassword_sa_token
  }

  type = "Opaque"
}
