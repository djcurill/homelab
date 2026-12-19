# Running Tailscale in a Proxmox LXC container

## The problem

`tailscaled` fails to start inside the container with:

```
CreateTUN("tailscale0"): open /dev/net/tun: no such file or directory
```

## How it works

Tailscale uses a **TUN device**: a virtual network card that exists only in software.

```
Your app → tailscale0 (TUN) → tailscaled (encrypts) → internet (UDP)
```

`tailscaled` reads packets from `/dev/net/tun`. Without that device, it exits.

An LXC container is not a full VM. It shares the Proxmox host's kernel and only sees the devices the host exposes. By default, `/dev/net/tun` is not one of them.

**Device passthrough** makes the host's `/dev/net/tun` appear inside the container. Nothing is installed, the device just becomes visible.

```
Proxmox host:  /dev/net/tun ──passthrough──▶  LXC container:  /dev/net/tun ──▶ tailscaled
```

## Fix with `pct` (run as root on the Proxmox host)

```bash
pct set <CTID> --dev0 /dev/net/tun
pct set <CTID> --features keyctl=1,nesting=1   # optional, listed on Tailscale's page
pct reboot <CTID>
```

Find the ID with `pct list`.

Verify:

```bash
pct config <CTID> | grep -E 'dev0|features'
pct exec <CTID> -- ls -l /dev/net/tun
```

Then, inside the container:

```bash
systemctl restart tailscaled
```

## Equivalent raw config

Add to `/etc/pve/lxc/<CTID>.conf` (Proxmox 7+):

```
lxc.cgroup2.devices.allow: c 10:200 rwm
lxc.mount.entry: /dev/net/tun dev/net/tun none bind,create=file
```

- `devices.allow` permits the device (char device 10:200 is the TUN device).
- `mount.entry` places it inside the container.


## Source

Tailscale docs: <https://tailscale.com/docs/features/containers/lxc/lxc-unprivileged>a
