# machiyotl

NixOS bootstrap for disposable VirtualBox VMs: a flake with modules, profiles and a template
that each VM's own flake in `/etc/nixos` builds on. See [README.md](README.md) and [docs/guide.md](docs/guide.md).

## Layout
- `flake.nix`: exports `nixosModules`, the VM template, disko, a devShell, and one
  `nixosConfiguration` per desktop that only CI evaluates.
- `modules/core.nix`, `modules/disk.nix`: base system and disko layout.
- `modules/features/`: one file per feature, toggled by `machiyotl.<feature>.enable`.
- `modules/desktops/`: one module per desktop, plus polybar and the VirtualBox resize helper.
- `profiles/`: turn features on with `mkDefault`.
- `template/`: the flake `install.sh` copies to each VM's `/etc/nixos`.
- `config/`: Doom, p10k and Claude Code files copied once to the user's home.

## Checks
- `nix flake check --no-build "path:$PWD"` before committing; CI runs the same.
- `nix develop` gives `gh` for pull requests.

## Conventions
- Minimal: only what's asked, no extra tools.
- The repo is never edited from a VM; changes worth keeping are copied here by hand.
- A new file under `config/claude` also goes in the list in `modules/features/claude-code.nix`.
- Public repo: no secrets, account IDs, hostnames or local paths.

## Where we are
- At the start of a session, read "Now" in docs/roadmap.md.
- At the end of every step, update it.
- Before proposing something, check docs/decisions.md (and docs/adr/, if present): it may already be decided, rejected or deferred.
