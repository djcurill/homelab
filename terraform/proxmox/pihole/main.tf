module "pihole" {
  source           = "../modules/lxc"
  vm_id            = 200
  hostname         = "pihole"
  template_file_id = "local:vztmpl/debian-13-standard_13.6-1_amd64.tar.zst"
  description      = "LXC hosting pihole"
  ipv4_address     = "192.168.2.100/16"
  cores            = 1
  memory_mb        = 512
  ssh_public_key   = pathexpand("~/.ssh/id_rsa.pub")
  password         = data.onepassword_item.pihole_root.password
  allow_nesting    = true
}

data "onepassword_item" "pihole_root" {
  vault = "homelab"
  title = "Pihole server root user"
}
