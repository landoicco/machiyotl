# 0001. 📚 The repo is a base, each VM has its own flake

**Date:** 2026-11-15
**Status:** Accepted

## Context
Many disposable VMs share one setup, but each may need its own changes.

## Decision
The repo exports `nixosModules` and a flake template; it is a base, not a machine.
Each VM has its own flake in `/etc/nixos`, with nix-vm as an input. `/etc/nixos` is
root-owned and a local git repo with no remote, so `nixos-rebuild switch` needs no arguments.
A VM's own changes go in its `configuration.nix`; the repo is never edited from a VM.

## Consequences
VMs follow the repo only when they update their nix-vm input. Anything worth keeping
from a VM has to be copied to the repo by hand.
