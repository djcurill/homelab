variable "proxmox_host" {
  type = string
}

variable "proxmox_ssh_user" {
  type    = string
  default = "root"
}

variable "proxmox_ssh_private_key_path" {
  type    = string
  default = "~/.ssh/id_rsa"
}

variable "template_vm_id" {
  type        = number
  default     = 9000
  description = "VM ID of the Debian template created by ../base"
}
