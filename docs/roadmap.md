# 🗺️ Roadmap

## Now
_Updated 2026-12-20_
- **Branch:** `docs/post-v1.2.0`: state docs up to date after v1.2.0, plus the pre-merge reminder in the VMs' `CLAUDE.md`.
- **Done:** roadmap and D-022; `config/claude/CLAUDE.md` asks for `/handoff` (and a docs-gardener review if docs changed) before each merge.
- **In progress / uncommitted:** all of the above.
- **Next:** commit, PR, merge; tag `v1.2.1`; install the daily-use VM from it.
- **Open questions:** feh is untested in a VM; check it first on the new VM, and fix it in its own branch if it fails.

## Next
1. Install a daily-use VM from tag `v1.2.1` (D-022); note here what fails or is missing.
2. Mouse cursor: verify Adwaita on i3 (background and apps) and Breeze on KDE (changeable in System Settings); fix what fails, in its own branch. See D-011, D-020.

## Done
- v1.2.0 (2026-12-20): NixOS 26.11, feh on i3, more Claude Code config, devShell, handoff docs and ADRs, renamed to machiyotl, README banner (#6).
- v1.1.0 (2026-11-20): Claude Code and Cursor (#5), polybar (#4).
- v1.0.0 (2026-11-19): i3 and install prompts (#3), CI and Docker prune (#2), VM flake template (#1).
