resource "proxmox_download_file"  "debian-13" {
	node_name = "pve"
	datastore_id = "local"
	content_type = "vztmpl"
	url = "https://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
}
