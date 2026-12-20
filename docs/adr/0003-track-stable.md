# 0003. 🏷️ Track stable, with unstable only for fast-moving tools

**Date:** 2026-11-15
**Status:** Accepted

## Context
VMs need a dependable base, but Claude Code and Cursor release fast and stable lags far behind.

## Decision
Track stable (`nixos-26.11`, `release-26.11`). Claude Code and Cursor come from a
`nixpkgs-unstable` input, through an overlay. They are still pinned in `flake.lock`, and
nixpkgs turns off their self-updaters. Not the official installers, which update outside the lock.

## Consequences
On each NixOS release, bump both branches and the template's `stateVersion`.
The overlay is a second nixpkgs instance to keep in the lock.
