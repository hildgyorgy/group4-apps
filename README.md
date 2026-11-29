# Group4 Community App Store for umbrelOS

Group4 is a community-maintained Umbrel App Store for integrations that are not
available in the official Umbrel App Store. The packages use upstream Docker
images and keep application-specific changes to a minimum.

## Apps

| App | Status | Architectures |
| --- | --- | --- |
| [Gerbera](group4-gerbera/) | Initial integration, ready for device testing | amd64, arm64, arm/v7 |
| Netdata | Planned | To be confirmed |

## Add the store

Add this repository's public GitHub URL in the umbrelOS App Store using
**Community App Stores**. The store ID is `group4` and every app ID uses the
`group4-` prefix.

> The repository is not public yet if you are reading this from a local clone.
> Publish it to GitHub before adding its URL to umbrelOS.

## Gerbera storage setup

During installation, select the folder containing the media library in the
Umbrel folder picker. It is mounted in the container at `/mnt/content` with
read-only access. No host-specific storage path is stored in this repository.

Gerbera keeps its generated configuration, SQLite database, and runtime state
in Umbrel-managed app data. umbrelOS 2.1 can also move that complete data root
to another storage device through the app's Storage settings.

## Compatibility notes

- The package targets the manifest and folder-access format included in
  umbrelOS 2.1.0-beta.2.
- Gerbera uses host networking because SSDP/UPnP discovery depends on multicast
  traffic that does not work correctly through Docker's default bridge.
- The web UI uses Gerbera's standard TCP port `49494`; SSDP uses UDP port
  `1900`. The package does not publish additional ports or request privileged
  access.
- The selected media library is read-only. Gerbera metadata and its database
  remain writable only inside Umbrel-managed app data.

## Device test checklist

Testing on an Umbrel device is intentionally manual and must be agreed before
running it:

1. Add the published repository URL as a Community App Store.
2. Install Gerbera and select a media folder in the Umbrel folder picker.
3. Open the web UI and confirm that `/mnt/content` is indexed.
4. Discover the server from a DLNA control point and play representative audio.
5. Restart the app and the Umbrel host; verify discovery and retained state.
6. Confirm that the media folder is still read-only from inside the container.
7. Repeat on both Raspberry Pi 4 and Raspberry Pi 5.

## Licensing and attribution

The integration files in this repository are licensed under the [MIT License](LICENSE).
Gerbera is developed by the Gerbera Project and distributed under GPL-2.0-only;
see the [upstream license](https://github.com/gerbera/gerbera/blob/v3.3.0/LICENSE.md).
The Gerbera name, icon, and screenshots remain the property of their respective
owners and are referenced from the upstream v3.3.0 repository.

This repository does not redistribute or modify the Gerbera application image.
