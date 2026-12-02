# homelab

> Building a home server out of second-hand business hardware: buying, auditing, firmware, recovery, and the services that run on top. Part of [learning-lab](../README.md).

## Roadmap

The plan, in order. This is a lab before it is a server: every stage is a learning goal disguised as an infrastructure goal.

1. ☑️ Acquire second-hand business desktop & audit it (identity, storage health, paperwork)
2. ☑️ Update firmware from Linux with `fwupd` / LVFS
3. ☑️ Recover BIOS (remove inherited admin password via motherboard jumper, set my own)
4. ☑️ Configure BIOS for server duty (power, virtualisation, boot)
5. 🅿️ Wake-on-LAN — parked, open leads logged in the entry file
6. ⬜ `openssh-server` with key-only login
7. ⬜ Docker + Portainer
8. ⬜ First self-hosted service (RSS reader)
9. ⬜ Media stack
10. ⬜ Rebuild as headless Debian (the "graduation" step)

## Progress

| Date | Milestone |
| --- | --- |
| 2026-11-19 | Bought Dell OptiPlex 3050 SFF (i5-7500, 8GB, 256GB SSD) for €70, audited identity & health |
| 2026-11-19 | BIOS 1.8.3 → 1.27.07 via fwupd; declined non-applicable Secure Boot db/dbx updates |
| 2026-11-20 | BIOS admin password removed via system board jumper; set own admin password |
| 2026-11-20 | Server-oriented BIOS configuration (AC recovery, virtualisation, AHCI, boot list) |
| 2026-11-20 | Wake-on-LAN investigated, packaged, and parked with a documented lead list |

## Lessons that stuck

1. **Every layer has an owner.** Firmware, driver, network manager, kernel, init, container runtime — half of debugging is finding out *which one* is failing you, not what command to run.
2. **Software stops where firmware starts.** An OS cannot remove a BIOS password; it lives in EEPROM. Knowing the boundary saves days of siege craft.
3. **Primary sources over summaries.** An AI summary and a forum post both guessed wrong about this machine; the official owner's manual settled it in one page.
4. **Update the fixes, decline the theatre.** Accept firmware and microcode updates; decline Secure Boot plumbing you don't use (zero benefit, irreversible writes).
5. **Opaque identifiers get copied, never eyeballed.** One misread character in a service tag spawned a whole conspiracy theory about swapped motherboards.
6. **Time-box the mystery, keep the notes.** WoL is a convenience, not a requirement. Parked with dignity, leads logged, learned from regardless.

## Entries

- [`001-optiplex-3050-resurrection.md`](001-optiplex-3050-resurrection.md) — the full week-one story: audit, firmware forensics, password recovery, and the Wake-on-LAN investigation.
