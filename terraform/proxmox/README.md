# Proxmox Terraform

Manages VMs on a single-node Proxmox cluster.

## Structure

Two root modules, each with its own state, provider config and `terraform.tfvars`.

```
proxmox/
  modules/vm/        # Reusable module for cloned VMs with cloud-init
  base/              # Shared infra: cloud image download, VM template (ID 9000)
  k3s/               # k3s nodes (nodes.tf), cloned from the template
```

Apply `base/` first. Other VM groups get their own directory next to `k3s/`.

## Adding a new VM

Add a module block to `k3s/nodes.tf`:

```hcl
module "my_new_vm" {
  source         = "../modules/vm"
  name           = "my-new-vm"
  template_vm_id = var.template_vm_id
  ip_address     = "192.168.1.110/16"
  ssh_public_key = trimspace(data.local_file.ssh_public_key.content)
  memory_mb      = 4 * 1024
  disk_size      = 50
}
```

See [modules/vm/README.md](modules/vm/README.md) for all available inputs.

## Usage

```bash
cd base   # or k3s
terraform init
terraform plan
terraform apply
```

Each directory requires `proxmox_host` variable — set via `terraform.tfvars` or `-var`.
