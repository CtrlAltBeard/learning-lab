# 001 — The €70 OptiPlex Resurrection

> A second-hand Dell OptiPlex 3050 SFF, bought to become a home server, turned out to be a three-day-long course in firmware forensics, asset auditing, hardware recovery, and network debugging. This is the log of what was done, what broke, and what stuck.

## Context

| | |
| --- | --- |
| Machine | Dell OptiPlex 3050 SFF (ex-corporate refurb) |
| CPU | Intel Core i5-7500 (7th gen, LGA1151) |
| RAM | 1 × 8GB DDR4-2400, one slot free (32GB max) |
| Storage | 256GB SSD (+ free M.2 2280 NVMe slot) |
| Everything else | No Wi-Fi/BT card, gigabit LAN, stock 180W PSU, iGPU (HD 630, Quick Sync) |
| Price | €70 |
| Goal | Home server: SSH + Docker + self-hosted services |

The machine arrived working, with a data-erasure certificate and a mystery: the BIOS setup was locked behind an admin password nobody gave me.

## Achievements

- Audited the machine's identity against its paperwork and the manufacturer's own records — all consistent (with one self-inflicted scare, see below).
- Flashed BIOS from 1.8.3 (2017) to 1.27.07 entirely from Linux, no Windows, no USB stick.
- Made two informed firmware-decline decisions (UEFI db and dbx updates).
- Removed an inherited BIOS admin password with a documented hardware method, then re-secured the firmware with my own password.
- Breadboarded a Wake-on-LAN setup across four different system layers, reached the limits of the stack, and documented the open leads.

## Step 1 — Identity & asset auditing

Second-hand hardware means a story; auditing means checking the story. Tools:

```bash
sudo dmidecode -t system      # what the firmware claims to be
sudo dmidecode -t baseboard   # motherboard identity
sudo smartctl -a /dev/sdX     # drive health: SMART, power-on hours, temperature
lscpu | grep -i virtual       # CPU virtualisation exposed to the OS
```

What was verified:

- **Service tag** (redacted here) firmware vs sticker vs manufacturer's support site: match. One earlier character misread sent me chasing a "swapped motherboard" theory — always copy opaque identifiers exactly.
- **Data-erasure certificate**: drive model and serial on the certificate vs the drive in the machine — character-by-character match. A certificate that doesn't match the hardware in front of you is decoration.
- **Storage health**: SMART clean, ~3.5 years of power-on hours, cool temps.

Habits reinforced: primary sources (official support pages, the owner's manual) beat AI summaries and forum posts; identifiers get copied, never eyeballed.

## Step 2 — Firmware forensics & flashing

Firmware update, the modern way — from inside Linux:

```bash
fwupdmgr refresh          # update LVFS metadata
fwupdmgr update           # stage and apply
fwupdmgr get-devices      # inventory: BIOS, TPM, flash chips, UEFI keys
```

How it works: the LVFS (Linux Vendor Firmware Service) — vendors publish firmware capsules to a vendor-neutral service; `fwupd` downloads and stages them; the capsule executes pre-OS on the next boot. No Windows, no USB stick, no vendor tool.

**The interesting part is the declines.** fwupd also offered:

- **UEFI CA update (`db`)** — refreshes the certificate database of *who may boot* when Secure Boot is enabled.
- **UEFI dbx update** — the revocation list of banned, vulnerable bootloaders.

Decision: declined both, on principle. This machine runs Linux with Secure Boot deliberately off; a signature database for a boot mode I don't use is a bouncer for a closed club. Zero benefit, small-but-irreversible risk (flash writes, no rollback). Rule kept from this: **accept firmware/microcode updates; decline Secure Boot plumbing unless Secure Boot is actually in use.**

The boot path cleanup, from inside the OS — removing dead boot entries left over from the previous owner's OS:

```bash
efibootmgr                     # list entries (Boot0000-style)
sudo efibootmgr -b XXXX -B    # delete a dead entry by number — never the one that boots your OS
```

## Step 3 — Hardware security & recovery: the BIOS password

The setup screen was locked behind an inherited admin password. Establishing the boundaries first:

- **The OS can't touch it.** GRUB and Linux run *after* firmware; firmware passwords live in EEPROM on the board.
- **The CMOS battery trick is folklore on modern business Dells** — passwords are stored in EEPROM and survive battery removal.
- **BIOS updates preserve it** — corporate IT must survive re-imaging and flashing; that's the point of the feature.

Password taxonomy, worth knowing before touching any of them:

- **Admin/Setup password** — gates BIOS settings and the one-time boot menu. The one worth setting.
- **System/Power-on password** — gates every boot. Life-ruining on a headless server.
- **Internal HDD password** — the *drive's firmware* refuses reads without it. Not encryption, vendor-dependent, lose it and the data is functionally gone. Don't set this; use LUKS inside Linux instead.

The fix, per the official owner's manual for this board — a **system board password jumper**:

1. Unplug, ground yourself, open the case.
2. Pull the plastic cap off the two password jumper pins.
3. Boot **once** — the password erases during that boot, not at cap-off.
4. Power off, put the cap back (some boards erase any new password while the cap is off).

A password designed to survive corporate decommissioning, wiped drives, and firmware updates — defeated by removing a small plastic hat for the duration of one boot. Afterwards, I set my own admin password (and only that one), so the settings are locked by the actual owner.

## Step 4 — BIOS configuration for server duty

With the firmware finally mine:

| Setting | Value | Why |
| --- | --- | --- |
| Deep Sleep Control | Disabled | Keeps standby power on the NIC ("enabled in S4/S5" *is* the bad setting; it switches deep sleep on) |
| AC Recovery | Power On After Loss | Power cut → machine reboots itself. The line between "a PC" and "a server" |
| VT-x / VT-d | Enabled (VT-x already was) | CPU + I/O virtualisation for future VMs |
| SATA mode | AHCI | `RAID On` hides disks behind Intel RST; AHCI is the honest single-disk mode |
| Boot list | UEFI only, OS entry first | One less boot vector; dead entries removed |
| Secure Boot | Off (unchanged) | Conscious choice for a Linux lab, not an oversight |
| Left alone | C-states, Turbo Boost, fan curves | Knowing which knobs to *not* turn is also a skill |

Security perspective for this setup: with an admin password set, on a home machine with no browser secrets and no remote services yet, the remaining "gaps" (Secure Boot off, PXE on the NIC) only matter to an attacker already inside the LAN with physical access. Threat model first, paranoia second.

## Step 5 — Wake-on-LAN: one feature through four layers *(parked)*

The crash course. One feature, four owners:

- **The driver arms the NIC** — `ethtool` sets the "wake on magic packet" flag, but only until reboot.
- **The network manager owns persistence** — on Linux Mint that's NetworkManager, and it resets the flag to its own default on boot. A hand-rolled systemd unit *will* get overridden.
- **The kernel's ACPI layer gates wake events** — `/proc/acpi/wakeup` lists which devices the kernel will accept as wake sources.
- **The firmware pays the electricity bill** — S3 (suspend) wake is armed by the driver at suspend time; S5 (shutdown) wake is armed by the BIOS, and Deep Sleep in S4/S5 cuts the NIC's standby power entirely. Two different WoL systems.

Commands that earned their keep:

```bash
sudo ethtool enp1s0 | grep Wake                              # read the flag (g = magic packet, d = off)
nmcli connection modify "NAME" 802-3-ethernet.wake-on-lan magic   # make NM own the flag, persistently
nmcli -f 802-3-ethernet.wake-on-lan connection show "NAME"  # verify the profile took
cat /proc/acpi/wakeup                                        # kernel-side wake gate
sudo tcpdump -ni any udp port 9                              # prove the packet actually arrives
```

The magic packet itself — a raw socket, no special tools needed (which matters when `wakeonlan`/`etherwake` aren't in your repos):

```python
import socket

mac = "AA:BB:CC:DD:EE:FF"  # target MAC
pkt = b"\xff" * 6 + bytes.fromhex(mac.replace(":", "")) * 16

for target in ("255.255.255.255", "192.168.0.255"):  # global + directed broadcast
    for port in (9, 7):                               # standard + legacy port
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
        s.sendto(pkt, (target, port))
        print("sent to", target, "port", port)
```

Where it stands: packet delivery **proven** (tcpdump), BIOS permission confirmed, flag armed via NetworkManager — and the box still sleeps through the spell. Open leads, for the day this gets un-parked: the NIC's ACPI wake entry reads `disabled`; NetworkManager has been seen reverting the flag after some boots.

**Parked, deliberately.** WoL is a convenience; the machine's job is to be *on*. The failure costs a three-second walk to a power button, and knowing when to time-box a mystery is also a debugging skill.

## The lesson that runs through everything: layer ownership

| Job | Owner on a typical Mint box | Symptom when you forget |
| --- | --- | --- |
| Boot security, S5 standby power | BIOS settings | Fighting the OS over problems the OS can't see |
| NIC wake flag, temporarily | `ethtool` | Works once, gone on reboot |
| NIC wake flag, persistently | NetworkManager profile | A systemd unit gets overridden; silent reversion |
| ACPI wake permission (S3) | Kernel (`/proc/acpi/wakeup`) | Flag armed, packet arrives, machine still sleeps |
| Firmware updates from Linux | fwupd / LVFS | Booting Windows for no reason |
| Start services at boot | systemd units | Cron doing init's job badly |
| Restart containers after crash/boot | Docker `--restart unless-stopped` | Cron again, without crash recovery |

"Which layer owns this?" is the first question now, before touching anything.

## Acknowledgements

Debugged in the company of a rubber duck. Half of this saga was narrated out loud, to a duck, until the narration itself revealed the answers (the duck's professional debut: [duck-therapy](https://github.com/CtrlAltBeard)). It stays. 🦆

---

*Hardware notes for future upgrades:* free DIMM slot (max 32GB DDR4-2400), free M.2 2280 NVMe slot, low-profile GPU only under the stock 180W PSU (~30W cards), iGPU Quick Sync already covers media transcoding.
