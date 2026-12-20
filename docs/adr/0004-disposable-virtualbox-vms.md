# 0004. 🧊 Disposable VirtualBox VMs

**Date:** 2026-11-15
**Status:** Accepted

## Context
The target is development VMs that can be created and thrown away at will.

## Decision
VMs are disposable: nothing machine-specific lives in this repo. disko partitions the disk
from `modules/disk.nix`: BIOS only, GPT with a BIOS boot partition for GRUB, root and
4 GiB swap on `/dev/sda`.

## Consequences
Installing is repeatable from the minimal ISO. Other hypervisors, UEFI or real hardware
would need a new disk layout.
