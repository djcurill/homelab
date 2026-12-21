data "cloudflare_api_token_permission_groups_list" "dns_write" {
  name  = urlencode("DNS Write")
  scope = "com.cloudflare.api.account.zone"
}

data "cloudflare_api_token_permission_groups_list" "zone_read" {
  name  = urlencode("Zone Read")
  scope = "com.cloudflare.api.account.zone"
}

data "cloudflare_zone" "danus_dot_xyz" {
  filter = {
    name = "danus.xyz"
  }
}

resource "cloudflare_api_token" "cert-manager" {
  name = "cert-manager-dns01"

  policies = [{
    effect = "allow"
    permission_groups = [
      { id = data.cloudflare_api_token_permission_groups_list.dns_write.result[0].id },
      { id = data.cloudflare_api_token_permission_groups_list.zone_read.result[0].id }
    ],
    resources = jsonencode({ "com.cloudflare.api.account.zone.${data.cloudflare_zone.danus_dot_xyz.zone_id}" = "*" }),
  }]
}


################
#  1password
################

data "onepassword_vault" "homelab" {
  name = "homelab"
}

resource "onepassword_item" "api_key" {
  vault    = data.onepassword_vault.homelab.uuid
  title    = "cert-manager-api-token"
  category = "login"

  section_map = {
    "API Credentials" = {
      field_map = {
        "key" = {
          type  = "CONCEALED"
          value = cloudflare_api_token.cert-manager.value
        }
      }
    }
  }
}
