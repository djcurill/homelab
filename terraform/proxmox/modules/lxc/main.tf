locals {
  password = var.password != "" ? var.password : random_password.generated[0]
}


resource "random_password" "generated" {
  count   = var.password == "" ? 1 : 0
  length  = 24
  special = true
}


resource "proxmox_virtual_environment_container" "this" {
  node_name   = var.node_name
  description = var.description

  started      = true
  unprivileged = true

  operating_system {
    template_file_id = var.template_file_id
    type             = var.os_type
  }

  features {
    # adds support for containerized apps
    nesting = var.allow_nesting
  }

  initialization {
    hostname = var.hostname

    ip_config {
      ipv4 {
        address = var.ipv4_address
        gateway = var.gateway
      }
    }
    user_account {
      keys     = [trimspace(file(var.ssh_public_key))]
      password = local.password
    }

    dns {
      servers = ["1.1.1.1"]
    }

  }

  network_interface {
    name = "veth0"
  }

  cpu {
    cores = var.cores
  }

  memory {
    dedicated = var.memory_mb
    swap      = 0
  }

  disk {
    datastore_id = "local-lvm"
    size         = var.disk_size_gb
  }
}
