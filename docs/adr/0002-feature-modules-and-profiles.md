# 0002. 🧩 Feature modules, profiles and one module per desktop

**Date:** 2026-11-18
**Status:** Accepted

## Context
VMs share most tools, but each should be able to drop any of them and pick its desktop.

## Decision
One file per feature in `modules/features`, holding both its NixOS and home-manager parts,
toggled by `nix-vm.<feature>.enable`. Profiles turn features on with `mkDefault`, so a VM
can turn any off; for now there is one, `development`. One module per desktop: `xfce`,
`kde`, `gnome`, `i3`.

## Consequences
A new tool means a new module plus a line in a profile. A VM's flake picks one profile
and one desktop.
