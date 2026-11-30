# swaydots

![Desktop: Thunar, Ghostty with fastfetch, and Firefox on noctalia.dev, over the dithered Earth wallpaper](assets/desktop.png)

![Noctalia launcher over the same wallpaper](assets/launcher.png)

Fedora 45 · Sway · Noctalia · Ghostty · zsh · JetBrainsMono Nerd Font

Screenshots in `assets/` are not a Stow package.

Fedora + Sway (WM) + Noctalia (shell), managed with GNU Stow (`stow -v --no-folding …` from this repo).

Home paths are symlinks into this tree — edit here, then commit. Don’t replace a symlink with a regular file.

`extra/` and `.skills/` are not stowed.

| Package | Maps to |
|---------|---------|
| `sway` | `~/.config/sway` — keybinds/WM only; Noctalia for launcher/OSD/bar/lock |
| `xdg` | mimeapps, portals, `environment.d` + `qt6ct` for Qt theming |
| `flatpak` | global Flatpak override: GTK config, KDE color scheme, user themes and icons |
| `noctalia` | bar + builtin and community theme templates |
| `nwg-displays` | `~/.config/nwg-displays/profiles` |
| `displays` | `~/.local/bin/displays` (display layout picker, Super+P) |
| `zsh` | `~/.zshrc`, `~/.zsh` plugins (submodules) |
| `starship` | `~/.config/starship.toml` (Noctalia palette block included) |
| `ghostty` | `~/.config/ghostty/config.ghostty` (`theme = noctalia`) |
| `fastfetch` | `~/.config/fastfetch/config.jsonc` |
| `herdr` | `~/.config/herdr/config.toml` (`[theme.custom]`) |
| `opencode` | `~/.config/opencode/opencode.json` (theme `matugen`) |
| `fonts` | fonts + fontconfig |
| `git` | `~/.gitconfig` |
| `codium` | VSCodium settings and keybindings. The default profile is the dev extension set; `jupyter` is the other profile |
| `cursor` | Cursor editor settings; the restore script seeds `~/.cursor/cli-config.json` from `extra/cursor-cli-config.json` if it is missing |
| `brave-origin` | Brave Origin extension list and keyboard shortcuts |

Both VSCodium profiles read the same settings and keybindings: Dark Modern, the activity bar hidden, and the command center off. Extension lists are `codium/sync/profiles/dev` and `codium/sync/profiles/jupyter`. After installing an extension, run **Sync Settings: Upload** in that profile.

Thin thread: Sway moves windows; every GUI verb is `noctalia msg …`. Qt apps need `qt6ct` + `QT_QPA_PLATFORMTHEME=qt6ct` (stowed; re-login after first stow).

Flatpak does not see `/usr/share/themes` or the session's `qt6ct` plugin. The `flatpak` package mounts GTK 3/4 config, `kdeglobals`, the color scheme, and the user theme and icon directories, and sets `QT_QPA_PLATFORMTHEME=kde` so a KDE runtime reads the Noctalia scheme. Restore copies `adw-gtk3` and `adw-gtk3-dark` into `~/.local/share/themes` (a symlink into `/usr` does not resolve in the sandbox) and links Adwaita and breeze-dark into `~/.local/share/icons`, where the papirus-icons template already keeps its recolored Papirus copy. Libadwaita flatpaks read the mounted `gtk-4.0/gtk.css` and the desktop portal's prefer-dark setting.

Enabled templates:

| Template | What is stowed |
| --- | --- |
| gtk3, gtk4, qt, kcolorscheme | GTK settings and qt6ct. GTK3 uses `adw-gtk3-dark` so those color names apply. The color scheme files are generated. |
| ghostty, sway | `theme = noctalia`, and Sway includes `~/.config/sway/noctalia`. The theme files are generated. |
| papirus-icons | Icon theme name `Papirus-Dark`. The recolored icon copies are not stowed. |
| bat, fzf, glow | zsh sources the fzf snippet and sets `GLOW_STYLE`. bat's `--theme=noctalia` config is generated. |
| starship, fastfetch, herdr | Prompt, fastfetch, and Herdr configs are stowed and include the current palette. Noctalia rewrites those color blocks. |
| opencode | `theme = matugen`. The theme JSON is generated. |
| lazydocker, antigravity | Hooks write their own configs. Those files are not stowed. |
| libreoffice | Enabled. The hook needs LibreOffice installed before it can write. Brave Origin has no template: its Appearance setting is Use GTK, so the window follows the Noctalia GTK palette. The `brave` and `chromium-based` templates are off because they only reach regular Brave's profile or a root-owned browser policy, and that policy would override Use GTK. |
| pywalfox | Firefox follows the palette. Noctalia is the native host. `bash extra/firefox-theme.sh` installs the host and the extension policy; restart Firefox after. |

`extra/restore-fedora.sh` installs fastfetch, Papirus, `adw-gtk3-theme`, and the Cursor agent CLI (`agent` on `~/.local/bin`), installs the Pywalfox host, stows the packages above, then runs `noctalia msg templates-apply`. Desktop apps are Thunar, Kate, Ark, GNOME Clocks, GNOME Calculator, Resources, Snapshot, and KDE Connect. Resources is the Terra package, not the Flatpak. Brave Origin is the default browser, and Super+B opens it. Super+F opens Thunar. Super+E opens Noctalia settings. Super+1 through Super+6 switch workspaces, and Super+Shift+1 through Super+Shift+6 move the focused window. Super+P runs `displays`, which picks `laptop`, `extend`, or `clone` in the Noctalia launcher; `displays extend` skips the picker. The lock screen fades in over 200 ms. The bar sits at the bottom: workspaces on the left, and on the right the tray, notifications, CPU, RAM, temperature and network speeds, then battery, brightness, the media glyph, volume, network, Bluetooth, session, and a clock reading like `Nov 24 Tue, 16:07`. `60-calendar.toml` collapses a Google event that appears in more than one calendar. Bar edits and the login-screen palette apply on their own. Window borders come from the Noctalia sway template. The `colors_changed` hook reloads Sway so the border color follows the palette, and copies the live bar into `10-bar.toml`. The same bar copy also runs when Noctalia starts. Run `bash ~/.config/noctalia/hooks/sync-bar.sh` to copy the bar immediately.

```bash
git clone --recurse-submodules <repo-url> ~/swaydots
cd ~/swaydots
git submodule update --init --recursive
stow -v --no-folding sway xdg noctalia nwg-displays displays zsh starship ghostty fonts git codium cursor fastfetch herdr opencode brave-origin
fc-cache -fv
```

Fresh machine: `bash extra/restore-fedora.sh`
