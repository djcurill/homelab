terraform {
  required_version = ">= 1.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.119"
    }
    local = {
      source = "hashicorp/local"
      version = "~> 2.9"
    }
  }
}
