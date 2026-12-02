# Linux 🐧

Daily-driver Linux: installs, configuration, desktop customization, and
the ongoing war between me and GPU drivers.

## Roadmap & progress

- [x] Command-line basics (linuxbasecamp tutorials)
- [x] OverTheWire Bandit, level 10
- [x] Arch Linux installation, start to desktop
- [ ] NixOS study guide (in progress)
- [ ] Filesystem & permissions deep dive
- [ ] systemd units: writing my own services
- [ ] Kernel + module management notes

## Contents

- [`arch-installation.md`](arch-installation.md) — partitioning, boot,
  drivers, desktop setup, and what went wrong.
- [`nixos-study-guide.md`](nixos-study-guide.md) — declarative config,
  flakes, and unlearning everything above.
- [`desktop-theming.md`](desktop-theming.md) — Conky themes, Termux
  customization, ricing notes.

## Lessons that stuck

- Distro choice is a tooling decision, not an identity. Switched daily
  driver because the previous release's GPU driver support collapsed;
  the new one's live session had it working out of the box.
- A live USB is the cheapest diagnostic tool in existence. Test hardware
  support *before* committing to an install.
- Not baking settings into dotfile backups: manually reconfigure the
  important stuff, restore data only. Restoring stale configs half the
  time recreates the problem you were escaping.
