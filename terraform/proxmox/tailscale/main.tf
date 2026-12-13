module "tailscale_subnet_router" {
  source         = "../modules/vm"
  name           = "tailscale-01"
  template_vm_id = var.template_vm_id
  ip_address     = "192.168.2.100/16"
  ssh_public_key = trimspace(data.local_file.ssh_public_key.content)
  memory_mb      = 256
  cpu_cores      = 1
  disk_size      = 30
  username       = "debian"
}

data "local_file" "ssh_public_key" {
  filename = pathexpand("~/.ssh/id_rsa.pub")
}
