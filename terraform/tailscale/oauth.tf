# The operator uses these credentials to manage devices via the Tailscale API and to
# create auth keys for itself and the devices it manages.
resource "tailscale_oauth_client" "k8s_operator" {
  description = "tailscale kubernetes operaotr"
  scopes      = ["devices:core", "services", "auth_keys"]
  tags        = ["tag:k8s-operator"]
  depends_on  = [tailscale_acl.this]
}
