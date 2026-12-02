# Arch(-based) Linux installation write-up

Goal: a clean, minimal install with hardware recognized on the first boot.
Written after the fact, kept because the failure modes below are the
interesting part.

## Preparation

- Verify the ISO checksum before writing it to a USB stick.
- Boot the live session and check hardware support **first**:
  network, GPU, keyboard, sound. If the live session sees it, the
  installed system will too.
- This exact step is what sold me on the switch: previous distro's newest
  release had GPU driver problems (confirmed upstream); the live session
  of the Arch-based distro recognized the GPU and had working drivers
  immediately.

## Partitioning

| Mount | Type | Size class |
|---|---|---|
| `/boot` (or ESP) | FAT32 | small |
| `/` | ext4/btrfs | rest |
| `/home` separate (optional) | ext4/btrfs | big |

Separate `/home` pays off at the next reinstall. Ask me how I know.

## Install sequence

1. Partition + format + mount.
2. Base system + kernel + firmware.
3. `genfstab` to generate the fstab; sanity-check UUIDs.
4. Timezone, locale, hostname. Hostname deliberately generic.
5. Bootloader install + regenerate config.
6. Reboot into the new system, then add a non-root user with sudo.

## Post-install essentials

- Graphics drivers: install the correct driver for the GPU before the
  first login attempt into a desktop environment, otherwise you get a
  black screen and anxious minutes.
- `sshd` stays **disabled** unless explicitly needed, and never with
  password auth when it is enabled.
- Package housekeeping: prefer what the distro ships; avoid installing
  a zoo of extra software.

## What went wrong (and the fix)

- **Black screen after GPU driver install:** wrong driver generation for
  the kernel. Boot to TTY, remove the mismatched package, install the
  right generation, rebuild initramfs.
- **fstab with stale device names:** always mount by UUID or label,
  never raw `/dev/sdX` names — those shuffle between boots.
- **Forgetting the microcode package:** random instability that looks
  like hardware failure. CPU microcode goes in the bootloader config.

## Rules I now follow

- Live-session first, install second.
- Print the install notes *before* starting; Wi-Fi drivers being broken
  mid-install makes reading documentation awkward.
- Write down every TTY rescue, because the next install will need it.
