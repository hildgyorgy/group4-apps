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

## Networking

Gerbera uses `network_mode: host` so SSDP multicast discovery works on the LAN.
The web UI and media HTTP service use TCP `14949`, outside the umbrelOS Machines
range (`40000–49999`). UPnP discovery uses UDP `1900`.
No Compose `ports` entries are used with host networking.

## First run

The upstream container creates its default configuration in
`/var/run/gerbera`. The default content directory is `/mnt/content`, matching
the Umbrel-managed folder mount. Open the app after installation to manage
scanning and Gerbera-specific settings.

## Upstream

- Project: https://github.com/gerbera/gerbera
- Container documentation: https://github.com/gerbera/gerbera/blob/v3.3.0/README.Docker.md
- License: GPL-2.0-only
