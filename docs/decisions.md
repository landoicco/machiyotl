# 🧭 Decisions

Big technical decisions live as ADRs in [docs/adr/](adr/README.md).

### D-001 · 2026-11-19 · 🪟 i3 is the light desktop
- **Status:** Accepted
- **Context:** a desktop that runs well in VirtualBox without 3D acceleration.
- **Decision:** i3 on X11. home-manager writes its config (default keys on Win), with dmenu, Alacritty, feh for the wallpaper and PCManFM; i3 itself splits the screen, so no tmux.
- **Why:** X11 runs well in VirtualBox; PCManFM is the lightest GTK file manager.
- **Rejected:** Wayland compositors like Hyprland, they need real 3D acceleration.

### D-002 · 2026-11-19 · 📊 polybar replaces i3bar
- **Status:** Accepted
- **Context:** i3 needs a status bar.
- **Decision:** polybar, one process with built-in modules only, no scripts. Workspaces come from EWMH (`internal/xworkspaces`). One layout; colors are a `nix-vm.polybar.colors` option. No compositor, so no rounded or floating bar.
- **Why:** with EWMH, nixpkgs' cached polybar works without i3 support.

### D-003 · 2026-11-18 · 🪶 No flake-parts
- **Status:** Accepted
- **Context:** how to structure the flake's outputs.
- **Decision:** a plain flake.
- **Why:** enough for one system and a few outputs.
- **Rejected:** flake-parts, not needed at this size.

### D-004 · 2026-11-18 · 🔒 Pinned versions, deliberate updates
- **Status:** Accepted
- **Context:** every VM should start from the same versions.
- **Decision:** `flake.lock` is in git. Updates are `nix flake update` in the repo, test, commit; each VM follows with `nix flake update nix-vm`.
- **Why:** no VM changes unless the repo does first.

### D-005 · 2026-11-19 · ✅ CI evaluates, it doesn't build
- **Status:** Accepted
- **Context:** catch broken configurations before they reach `main`.
- **Decision:** GitHub Actions (`cachix/install-nix-action`) runs `nix flake check --no-build` on every pull request and push to `main`.
- **Why:** evaluating catches most breakage without building whole systems.

### D-006 · 2026-11-18 · 🧪 install.sh locks the VM's flake first
- **Status:** Accepted
- **Context:** the VM's flake is created during install.
- **Decision:** install.sh locks it before installing.
- **Why:** Nix never sees it change mid-install.

### D-007 · 2026-11-18 · 🔧 Hardware config without filesystems
- **Status:** Accepted
- **Context:** each VM needs its hardware config; disko already defines the disks.
- **Decision:** `nixos-generate-config --no-filesystems`, kept in the VM's `/etc/nixos`.
- **Why:** no `--impure` needed.

### D-008 · 2026-11-18 · 📅 stateVersion per VM
- **Status:** Accepted
- **Context:** `stateVersion` must match the release a system was installed with.
- **Decision:** it lives in each VM's `configuration.nix`, set at install and never changed.
- **Why:** existing VMs keep theirs when the template's is bumped.

### D-009 · 2026-11-19 · 🪪 Hostname asked at install, fixed user
- **Status:** Accepted
- **Context:** VMs need distinct names.
- **Decision:** install.sh asks for the hostname (`nix-vm` by default) and writes it to the VM's `flake.nix`, which names its configuration after it. The user is always `licaza`.
- **Why:** the configuration name follows the hostname, so `nixos-rebuild switch` needs no arguments.

### D-010 · 2026-11-15 · 🛡️ Isolated VMs, Guest Additions on
- **Status:** Accepted
- **Context:** how much the VM shares with the host.
- **Decision:** no shared clipboard, drag and drop or folders. Guest Additions are on.
- **Why:** isolation from the host; `nixos-generate-config` enables Guest Additions on VirtualBox.

### D-011 · 2026-11-20 · 🖱️ Each desktop keeps its own cursor
- **Status:** Accepted
- **Context:** a shared Adwaita cursor from `home.pointerCursor` never applied: it only writes files, while Plasma reads `kcminputrc` and GNOME reads dconf.
- **Decision:** each desktop keeps its own (Breeze on KDE, Adwaita on GNOME). Only i3, which has none, gets Adwaita, set on its root window with `xsetroot` at startup.
- **Why:** `none+i3` never runs `~/.xsession`, where home-manager's own `xsetroot` lives.

### D-012 · 2026-11-15 · 📧 Public, system-wide git identity
- **Status:** Accepted
- **Context:** commits are made both as the user and with `sudo git` in `/etc/nixos`.
- **Decision:** the git identity (name and email) is set in `/etc/gitconfig` and is public on purpose.
- **Why:** `sudo git` commits carry it too.

### D-013 · 2026-11-15 · 📁 User configs copied once
- **Status:** Accepted
- **Context:** Doom, p10k and Claude Code configs change often, by hand or by Claude.
- **Decision:** plain files copied once. install.sh copies Doom to `~/.config/doom` and p10k to `~/.p10k.zsh` at install; Claude Code's `CLAUDE.md`, `settings.json`, hook, agent and skill go to `~/.claude`, each on the first rebuild that finds it missing.
- **Why:** edits made on the VM survive rebuilds.

### D-014 · 2026-11-15 · 🧠 Doom without LSP
- **Status:** Accepted
- **Context:** editor support for many languages.
- **Decision:** Doom uses tree-sitter but no LSP.
- **Why:** language tooling comes from each project's flake.

### D-015 · 2026-11-15 · 🧩 VS Code and Cursor unmanaged
- **Status:** Accepted
- **Context:** editors with their own settings and extension sync.
- **Decision:** VS Code and Cursor are only installed; their extensions and settings are unmanaged.
- **Why:** keeps the repo minimal.

### D-016 · 2026-11-20 · 🤖 Claude Code and Cursor are opt-in
- **Status:** Accepted
- **Context:** not every VM needs AI tools.
- **Decision:** `nix-vm.claudeCode.enable` and `nix-vm.cursor.enable`, commented out in the template, not in the profile. Credentials, memory and plugins stay out of the repo; each VM logs in once.
- **Why:** a VM turns them on only when it needs them.

### D-017 · 2026-11-15 · 🧹 Self-cleaning VMs
- **Status:** Accepted
- **Context:** disposable VMs have small disks.
- **Decision:** weekly Nix GC (older than 7 days), store optimisation and Docker auto-prune, unused images included (`--all`).
- **Why:** the disk doesn't fill up over time.

### D-018 · 2026-11-15 · 🔐 No secrets in the repo
- **Status:** Accepted
- **Context:** the repo is public.
- **Decision:** no secrets in it; the user password is set during install.
- **Why:** nothing in git can leak.

### D-019 · 2026-12-20 · 🧑‍💻 A devShell with only gh
- **Status:** Accepted
- **Context:** pull requests are made with `gh`, which isn't installed system-wide.
- **Decision:** `devShells.x86_64-linux.default` in `flake.nix`, with only `gh`.
- **Why:** tooling stays minimal and scoped to working on the repo.

### D-020 · 2026-12-20 · 🗺️ Open problems live in the roadmap
- **Status:** Accepted
- **Context:** the cursor fix ships unverified and needs tracking.
- **Decision:** open problems are items in `docs/roadmap.md`, not GitHub issues.
- **Why:** the state lives in the repo, so a session on any VM sees it.

### D-021 · 2026-12-20 · 🧊 Renamed from nix-vm to machiyotl
- **Status:** Accepted
- **Context:** the repo is a portfolio project and needed a better name.
- **Decision:** `machiyotl`, Nahuatl for "a model to draw from", for the repo, the option namespace (`machiyotl.<feature>`), the VM template's input and the default hostname. Earlier entries and ADRs keep the old name.
- **Why:** the author names projects in Nahuatl, and every VM is drawn from this one.
- **Rejected:** `machiyo`, the bare stem, isn't a dictionary entry.

### D-022 · 2026-12-20 · 🏷️ The daily-use VM follows tags
- **Status:** Accepted
- **Context:** a VM following `main` picks up every merged change on `nix flake update`.
- **Decision:** the daily-use VM sets `inputs.machiyotl.url` to a release tag (`?ref=vX.Y.Z`) and moves to a new tag on purpose. Disposable test VMs can follow `main` or a branch.
- **Why:** the VM used every day only changes when a release is chosen.
- **Rejected:** following `main`, any merge would reach it on the next update.
