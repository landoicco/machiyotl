# 0005. 🏠 home-manager as a NixOS module

**Date:** 2026-11-15
**Status:** Accepted

## Context
Some settings are per user (shell, user folders, window manager config), not system-wide.

## Decision
home-manager runs as a NixOS module, only for per-user settings: zsh, user folders,
and i3 and polybar.

## Consequences
One `nixos-rebuild switch` applies both. Everything else stays in plain NixOS options.
