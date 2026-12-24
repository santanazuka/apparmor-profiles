## AppArmor profiles

Local AppArmor profiles for selected applications, plus repository-owned abstractions and local overrides.

## Layout

- `<profile>` — main profile, attached to the packaged executable(s).
- `abstractions/<name>.d/` — reusable rules included by profiles.
- `local/<profile>` — site-local additions, included by the main profile.
- `sync.sh` — symlinks all profiles, abstractions, and local files into `/etc/apparmor.d`.

## Profiles

| Profile | Covers |
|---|---|
| `chromium` | Chromium and its helper profiles |
| `firefox` | Firefox and Firefox ESR (`/usr/bin/firefox`, `/usr/bin/firefox-esr`) |
| `luanti` | Luanti (formerly Minetest) game client |
| `luantiserver` | Luanti (formerly Minetest) dedicated server |
| `NetworkManager` | NetworkManager daemon |
| `qbittorrent` | qBittorrent GUI |
| `qbittorrent-nox` | qBittorrent headless daemon |
| `bluetoothd` | BlueZ Bluetooth daemon |
| `stubby` | Stubby DNS-over-TLS stub resolver |
| `mullvad-daemon` | Mullvad VPN privileged system daemon |
| `mullvad-vpn` | Mullvad VPN desktop client |
| `mullvad-exclude` | Mullvad split-tunneling setuid launcher helper |
| `mullvad-problem-report` | Mullvad diagnostic report collector/sender |
| `protonvpn-app` | Proton VPN GTK desktop client |
| `opencode` | OpenCode CLI/TUI coding agent (`~/.opencode/bin/opencode`) |
| `opencode-desktop` | OpenCode desktop app + bundled CLI/TUI (`/usr/bin/opencode`) |

`local/firefox` is shared by Firefox and Firefox ESR. Profile-specific helper and crash-reporter subprofiles stay in their main profile files. `opencode` and `opencode-desktop` share `abstractions/opencode.d/*`.

## Usage

Install symlinks into `/etc/apparmor.d`:

```sh
sudo ./sync.sh
```

Reload a profile after editing it or its dependencies:

```sh
sudo apparmor_parser -r -T /etc/apparmor.d/<profile>
```

Check loaded profiles:

```sh
sudo aa-status
```

Put machine-specific additions in `local/<profile>`, not in the main profile. Remove or adjust rules there if an application has custom configuration, cache, or executable paths.
