<p align="center"><img src="docs/assets/banner.svg" alt="machiyotl: a NixOS recipe for disposable dev VMs" width="100%"></p>

*[machiyotl](https://gdn.iib.unam.mx/diccionario/machiyotl/113564)* (Nahuatl):
"ejemplo o dechado de donde sacamos", a model to draw from (Molina, 1571).

NixOS bootstrap for disposable VirtualBox development VMs: boot the minimal ISO,
run one script, and get a complete desktop with the same tools every time.

## 🧊 How it uses Nix

- A flake exports NixOS modules, a profile and a VM template. Each VM has its own
  small flake in `/etc/nixos` that imports them, so a VM can add or drop things
  without touching this repo.
- Every tool is a module with a `machiyotl.<name>.enable` option; the `development`
  profile turns them on with `mkDefault`, and a VM can switch any off.
- [disko](https://github.com/nix-community/disko) partitions the disk and
  home-manager handles per-user settings (shell, i3, polybar).
- Versions are pinned in `flake.lock` and change only when the repo is updated
  and a VM runs `nix flake update machiyotl`. Claude Code and Cursor come from
  `nixpkgs-unstable`, pinned the same way.
- CI evaluates every desktop's configuration with `nix flake check --no-build`.
- `nix develop` gives the shell used to work on the repo.

Scope: one maintainer, x86_64 VirtualBox VMs with BIOS boot. It isn't meant for
real hardware (see [ADR 0004](docs/adr/0004-disposable-virtualbox-vms.md)).

## 📦 What you get

- 🖥️ Desktop of choice: XFCE, KDE, GNOME or i3
- 🐚 zsh + Powerlevel10k; ✍️ Doom Emacs and VS Code
- 🐳 Docker, git and Brave, plus basic CLI tools
- 🤖 Optional Claude Code (with its config) and Cursor
- 🧹 Self-cleaning: weekly Nix GC and Docker prune

## 🚀 Quick start

Boot the NixOS minimal ISO in a new VirtualBox VM, then:

```bash
curl -LO https://raw.githubusercontent.com/landoicco/machiyotl/main/install.sh
sudo bash install.sh   # asks for the desktop and hostname
```

## 📚 Docs

- 📖 [Guide](docs/guide.md): create, install, use and delete a VM
- 🗺️ [Roadmap](docs/roadmap.md): where it stands and what's next
- 🧭 [Decisions](docs/decisions.md) and [ADRs](docs/adr/README.md)
