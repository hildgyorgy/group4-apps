# Gerbera integration notes

This package runs the official, multi-architecture `gerbera/gerbera:3.3.0`
image, pinned to its multi-platform image digest.

## Runtime layout

| Purpose | Container path | Access |
| --- | --- | --- |
| Configuration, SQLite database, runtime state | `/var/run/gerbera` | Read/write, persistent |
| User-selected media library | `/mnt/content` | Read-only |

The media mount is declared through `folderAccess` in `umbrel-app.yml`. umbrelOS
resolves the folder selected by the user and adds the mount to the `server`
service at runtime. Do not add a device-specific host path to the Compose file.
The container runs as UID/GID 1000 through the upstream image's `UID` and `GID`
environment variables, allowing access to Umbrel's native Music directory
without changing its host permissions. The persistent app data mount is kept
at the same path across updates so existing configuration and database survive.

## Networking

Gerbera uses `network_mode: host` so SSDP multicast discovery works on the LAN.
A loopback-only Caddy proxy on TCP `14949` connects Umbrel's ingress to
the Gerbera web UI. Gerbera listens on the host's IPv4 multicast interface
on TCP `14950`, which DLNA clients use directly. UPnP discovery uses UDP
`1900`. The interface address is resolved by umbrelOS when starting the app.

## First run

The upstream container creates its default configuration in
`/var/run/gerbera`. The default content directory is `/mnt/content`, matching
the Umbrel-managed folder mount. Open the app after installation to manage
scanning and Gerbera-specific settings.

## Upstream

- Project: https://github.com/gerbera/gerbera
- Container documentation: https://github.com/gerbera/gerbera/blob/v3.3.0/README.Docker.md
- License: GPL-2.0-only
