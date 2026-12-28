# 002 — The €70 Twin: a benchmark duel, a harvest, and the two-port law

> A second OptiPlex 3050 SFF, bought for the price of one new RAM stick during a RAM-price crisis, was never meant to become a second server. It was meant to be a benchmark opponent, a parts donor, and finally a shelf. This is the log of the comparison, the transplant, the connector forensics, and why an entire EOL chassis is the backup plan.

## Context

| | |
| --- | --- |
| Machine | Dell OptiPlex 3050 SFF (ex-corporate refurb) — "the twin" |
| Service tag | 60808N2, factory ship date March 2018 (the main machine ships Oct 2018 — newer, stays primary) |
| CPU | Intel Core i5-7500 — identical to the main machine, verified |
| RAM | 1 × 8GB DDR4-2400 Hynix HMA81GU6AFR8N-UH — now transplanted into the main machine |
| Storage | 256GB Samsung MZ7LN256HAJQ — now the main machine's internal backup target |
| Price | €70 |
| Goal | Spare pool for the production server + donor for backup rung 2 |

The economics that justified the purchase: in December 2026 a single new 8GB DDR4 stick cost about €70, used pulls €25-60. The twin was an entire working i5-7500 machine for the price of one new stick. Cheapest RAM on the market, machine included. Everything else it carried — drive, PSU, board, cooler — was free at that point.

## Achievements

- Benchmarked two "identical" machines with identical methodology and settled the swap question with a decision rule written before the data existed.
- Audited a factory manifest against physical hardware and caught the fleet's ghost: both machines run the same Samsung SSD the manifest doesn't mention.
- Transplanted RAM and SSD into the production server, each verified with targeted tests: 16GB dual channel, internal backup disk.
- Learned the two-port law the honest way: power splits, data doesn't. And why SATA data splitters don't exist at all.
- Parked (not killed) the optical drive: disconnected in place, revivable in five minutes, procedure documented.
- Shelved a whole chassis of EOL spare parts as the disaster-recovery plan for a machine whose parts the market no longer stocks.

## Step 1 — The manifest vs the machine

The factory parts manifest said 128GB Hynix SC308. The shop's shelf label said 256GB. Neither was right about what was actually inside. Verification:

```bash
lsblk -d -o NAME,SIZE,MODEL        # what the kernel sees
sudo smartctl -a /dev/sdX | grep -E "Power_On|Wear|Reallocated|Pending|Uncorrect"   # what the drive admits
```

The twin's drive: Samsung MZ7LN256HAJQ, 27,949 power-on hours, wear leveling 89/100, zero errors. The main machine's drive: the same Samsung model, 30,621 hours, wear 89, zero errors, and — confirmed after purchase — the same type of professional data wipe on both. Two machines from the same corporate fleet: same SSD model, near-identical wear, same erasure standard. The fleet had swapped both machines to Samsung after the factory manifest was written.

Lesson: a factory manifest describes what shipped in 2018. SMART describes what is in front of you. Audit the hardware, not the paperwork — and treat a parts list as a claim, not a fact.

A related lesson from `fwupdmgr get-devices`: its device list is an inventory of what is physically present. Reading it closely ("why does the list show a Samsung?") is what exposed the manifest error in the first place.

## Step 2 — Firmware parity work, while the machine was whole

Same discipline as the first machine, done before any stripping — the spare board must be plug-in-and-go:

- `fwupdmgr refresh && fwupdmgr get-updates`: the twin's BIOS 1.31.0 is the top of the line; the main machine's 1.27.0/1.27.07 is the LVFS ceiling — 1.31.0 exists only through Dell's own channel. Version parity between the two boards is impossible via fwupd and accepted as cosmetic: both firmwares carry the full server profile.
- Declined the offered UEFI CA (2011→2023) and dbx capsule updates again. The rule from the first saga holds: accept firmware/microcode; decline Secure Boot plumbing on a machine that doesn't use Secure Boot.
- Full server profile set on the twin: VT-x/VT-d on, AHCI, UEFI-only, Deep Sleep off, AC Recovery = Power On. Passwordless by decision: in a disaster, disks move into this chassis and the homelab boots — no password hunt in the middle of a recovery.

## Step 3 — Bench day: the duel

Two identical i5-7500 machines, one ten-minute load, same afternoon, panel on:

```bash
stress-ng --cpu 4 --timeout 600s --metrics-brief
watch -n 30 sensors | grep "Package id 0"    # stress-ng logs its own metrics, not temperatures
```

| Machine | Avg temp | Peak temp | bogo ops/s | Throttling |
| --- | --- | --- | --- | --- |
| Twin | ~55°C | 64°C | 6130 | none |
| Main | ~55°C | 65°C | 5831 | none |

Before the numbers, the rule was written: a clear 8-10°C twin win means swapping the crown. A tie means the incumbent keeps it, because the no-work path wins ties. The result was a one-degree difference, which is sensor and ambient noise. The crown never moved.

Lesson: set the decision rule before the data arrives, or the data will be argued with afterward. And a tie is a result, not a missing verdict. (An early "8 logical CPUs" reading on the main machine was a miscount — the i5-7500 has no hyperthreading. `lscpu` over eyeballs, every time.)

Side incident, logged for the pattern-watchers: after two days unplugged, the main machine's first boot went to a black screen after the LightDM login (session services timed out). Fix: `sudo systemctl restart lightdm`. Once is noise; twice is a pattern with `journalctl -b -1` already captured.

## Step 4 — The RAM transplant

```bash
free -h                                                        # the receipt
sudo dmidecode -t memory | grep -E "Size|Type:|Speed|Locator|Part Number"   # the inspection
stress-ng --vm 2 --vm-bytes 6G --vm-method all --timeout 60s --metrics-brief # the proof
```

DIMM1: the twin's Hynix HMA81GU6AFR8N-UH. DIMM2: the main machine's original Samsung M378A1K43CB2-CRC — part number finally inventoried after a month of ownership. Two brands, same 8GB, same DDR4-2400: dual channel within spec, nothing exotic. The stick had already passed hours of memtest86+ in the twin, so the transplant test was a 60-second `--vm` run: 6.8M bogo ops, zero failures.

The detail that proved the upgrade was already working: swap usage fell from 104Mi to 0B. The machine had been quietly paging at 8GB and nobody had caught it.

Lesson: "I can see 16GB" is the receipt, `dmidecode` is the inspection, and a minute of load is the proof. Verified is not assumed.

## Step 5 — The two-port law: second-drive forensics

The ambition was innocent: two SSDs plus the DVD, no purchases, cables already owned from two machines. The chassis disagreed, on three separate grounds:

1. **The board has exactly two SATA data ports.** Two SSDs + one DVD = three data connections = impossible over SATA. No cable changes this count; cables don't create ports.
2. **No SATA data splitter exists, at all.** SATA is point-to-point by design — one port, one device — since 2003, when it replaced IDE/PATA, the last standard that genuinely carried two drives per cable. Port multipliers exist but need controller support this board lacks. The only honest way to add data ports is a PCIe SATA card, which was rejected: adding a component, a driver, and a failure surface so a decorative drive can stay on the org chart is the wrong trade on an uptime machine.
3. **The PSU harness ends in one standard SATA plug + one slimline plug.** Slimline fits slim optical drives and nothing else — physically incompatible with a 2.5" SSD. And the harness is one assembly off a single board header, so the twin's harvested power lead had nothing to plug into.

The decisions that fell out:

- **Power:** one universal 15-pin SATA power Y-splitter (1 male → 2 female, Digitus AK-430405-003-M, AWG18), inline on the harness's standard plug. Two SSDs fed, zero shape translation, one €4 part.
- **Data:** the DVD's cable is already seated in SATA1 at the board — its drive end simply moves to the new SSD.
- **The M.2 2280 slot sits free in both machines** (PCIe 3.0 x2, NVMe-capable, ~800 MB/s ceiling) — the only true addition path, reserved for future model storage.
- **Rejected:** laptop 9.5mm ODD-bay caddies. They look like the frictionless answer, but they end in a slimline edge connector for a laptop motherboard socket the 3050 doesn't have. A product built to hide friction only works in the chassis it was designed for.
- **The parking doctrine:** the DVD stays mounted, electrically disconnected. Revival = panel off, slimline plug back in, data cable moved back — five minutes, zero purchases. Parked, not killed.

## Step 6 — Harvest day: backup rung 2

The last physical step of the plan, executed the day the splitter arrived:

```bash
lsblk -f                                   # confirm both disks, note which is which by model
sudo wipefs -a /dev/sdX                    # the twin's Mint install and its 'user' account, gone
sudo sgdisk -Z /dev/sdX                    # fresh GPT
sudo mkfs.ext4 -L backup-internal /dev/sdX1 # fresh filesystem, honest label
blkid                                      # UUID for fstab — never device names
```

`/etc/fstab` by UUID, `noatime`, then the second rsync target added to the backup script. The 320GB external USB stays as the cold copy — the posture becomes internal mirror plus cold external, two rungs of the backup ladder on hardware already owned.

Verification, with numbers: both Samsungs in `lsblk` (identified by biography — 27,953 power-on hours, serial ...749; the kernel had swapped the names, the main disk was sdb, not sda), `free -h` at 16Gi, and the first sync complete: 90,641 files, delta re-runs exiting 0 in two seconds, settling at 2.5G once the trash backlog propagated out. The home backup is small because it's honest — models and caches are excluded by policy, so ~16G of home becomes a few GB of data worth protecting. The disk's second job: Timeshift's snapshot target moved onto it the same day, freeing the main SSD of its biggest tenant.

## Postscript — the week the backup lied to nobody, and nobody listened

Two lessons from bring-up, both worth their own paragraph.

First: the weekly backup had been failing silently since Dec 17. The script logged every failure, loudly, to the journal. Nobody read the journal for seven days. The cause was legitimate — a mass-deletion week (the FreshRSS execution, a trash purge, session-log churn) tripped `--max-delete=500`, which refused to propagate ~8,800 deletions without a human decision. The panic limiter worked exactly as designed; the monitoring didn't exist. The fix: review the pending deletions with a dry run, approve them deliberately, propagate in a one-off catch-up, then raise the standing limit to 2000 so routine churn passes while genuine runaways still trip the alarm. Also fixed: a script bug where a /home failure skipped /etc entirely — the external's /etc was frozen at Dec 10, missing the whole Mint 27 upgrade.

Second: "the script ended immediately" was diagnosed as failure and was actually success. The external drive's 71G had been misread as the size of a home backup; it's actually ~10G of home+/etc plus a Timeshift snapshot plus months of stale, `--delete`-protected leftovers (pre-exclude models never get removed without `--delete-excluded`). The real mirror is 3.7G, so a finished sync takes seconds. Before assuming a backup failed, read the evidence it prints: journal `done` lines, and a `--info=progress2` delta run reporting `to-chk=0/N` — rsync exiting 0 in two seconds is what victory looks like on a small mirror. The remaining open item: a monitor that reads the journal, or a weekly ritual that does — Kuma watches services that never failed while the one thing that did, sat in the dark.

Third, the epilogue that nearly reopened the case: file counts said the backup held 61,012 files while the source had ~90,000 in rsync's list, a gap of 30,000 that looked like a missing tree. The reconciliation: the exclude patterns written for Brave's config directory catch Brave's flatpak copy even harder — `.var/app/com.brave.Browser` alone was carrying ~31,000 excluded cache files and 2.7G of excluded bytes. Every "missing" file matched an exclude pattern, every surplus was the trash purge pending propagation, and the delta run's `to-chk=0` was the truth all along. Lesson: on a live desktop, never compare `du` and `find` counts between source and mirror — half the source is excluded by design and the other half is moving. Trust rsync's own accounting, run the delta, read the exit code.

The closing form: the script now also writes a reproducibility manifest (`/etc/system-manifest`: dpkg inventory, manual package list, flatpak list) before every run, and since it lives in `/etc/cron.weekly/`, it backs itself up — restore /etc from the mirror and the backup tool is among the first files back. Trash is excluded outright (backing up garbage trips the panic limiter and wastes mirror space), and the open-webui corpse of a manual `data-backup-2026-12-09` directory died on the day the ladder earned trust. The 256G drive that looked 98% wasted ended the week carrying the live-data mirror, the Timeshift snapshots, and the restore recipe. Case closed on evidence.

## The spare-parts shelf: why a whole EOL chassis is the backup

The twin's chassis goes to the shelf, labeled, holding: system board, i5-7500 left seated (cooler finger-loose by design), 180W PSU with its harness, blower heatsink, DVD drive, 2.5" caddy, bezel. Every proprietary, failure-prone part of the production server on one shelf. The parts bag gains the twin's SATA data cable.

Why a whole machine, for a box that now has no RAM and no drive: the spare market for this hardware is thin and slow. A December 2026 scan found zero 240W SFF PSUs in EU stock on eBay; a UK unit meant €29.81 plus €14.72 shipping plus customs risk; an i7-7700 costs about €65 landed whenever it's wanted. For EOL business hardware, the cheapest fast spare is a whole twin, bought while they're still €70 in charity shops — not hunted at 2 AM three years from now when the PSU dies.

The DR procedure, one paragraph: pull main SSD, RAM, and backup SSD from the production machine, seat them in the twin chassis, power on. The BIOS profile already lives in that board, passwordless by decision. The homelab boots.

## The lesson that runs through everything: audit the object, not the paper

| Claim | Source | Reality |
| --- | --- | --- |
| "256GB Hynix SC308" (both machines) | factory manifest CSV | Both drives are Samsung MZ7LN256 — the fleet swapped them post-factory. The manifest describes 2018, not today. |
| "8 logical CPUs" | an eyeball miscount | i5-7500 has no hyperthreading. `lscpu` decides. |
| "A splitter lets me keep all three drives" | intuition | Two SATA data ports = two SATA devices, forever. Power splits; data doesn't. |
| "The DVD has to come out" | an early assumption | Only its connections had to go. Parked ≠ killed. |
| "One machine must win the bench" | benchmark instinct | A tie is a result. The decision rule was written first, and the tie resolved it. |

## Acknowledgements

Same rubber duck, promoted: it now supervises a two-machine fleet and heard every cable-connector argument out loud until the arguments embarrassed themselves. The duck remains undefeated. 🦆

---

*Hardware notes for future upgrades:* spare pool = whole twin chassis (board, i5-7500, 180W PSU, heatsink, DVD, caddy); parts bag = one SATA data cable. Free M.2 2280 NVMe slot is the only true storage expansion path (~800 MB/s on PCIe 3.0 x2). Tripwires: 1TB NVMe ≤€60; 32GB (2×16) UDIMM kit ≤€100 (then the twin's 8GB stick becomes the spare board's RAM); i7-7700 ~€65 landed (marginal on this platform); 240W SFF PSU part numbers JVW1K / DK87P / J61WF / HU240NM-00 — SFF only, never Mini Tower.