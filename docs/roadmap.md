# 🗺️ Roadmap

## Now
_Updated 2026-12-20_
- **Branch:** `fix/cursor`: stabilize the repo so the next VM is the daily-use one.
- **Done:** NixOS 26.11, feh on i3, Claude Code config for VMs, devShell with `gh`, decisions migrated to `D-NNN` and ADRs.
- **In progress / uncommitted:** handoff files (`AGENTS.md`, `CLAUDE.md`, this roadmap).
- **Next:** docs-gardener review and README polish; update `pr-body.md`; merge.
- **Open questions:** feh is untested in a VM; if it fails, it gets its own fix.

## Next
1. Install a daily-use VM from `main`; note here what fails or is missing.
2. Mouse cursor: verify Adwaita on i3 (background and apps) and Breeze on KDE (changeable in System Settings); fix what fails, in its own branch. See D-011.

## Done
- v1.1.0 (2026-11-20): Claude Code and Cursor (#5), polybar (#4).
- v1.0.0 (2026-11-19): i3 and install prompts (#3), CI and Docker prune (#2), VM flake template (#1).
