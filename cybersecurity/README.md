# Cybersecurity 🔐

Foundations, labs, and automation. Career direction: blue-team /
security engineering, so the emphasis is on *understanding* systems and
*building* defensive tooling.

## Roadmap & progress

- [x] Core concepts: CIA triad, threat types, CIA vs. risk, hashing vs.
  encryption
- [x] Homelab with vulnerable VMs (attacker + target VMs)
- [x] TryHackMe rooms (see [`tryhackme/`](tryhackme/README.md))
- [x] SIEM prototype on Android/Termux (logs, monitoring, alerting)
- [x] Security automation scripts in Python
- [ ] Networking fundamentals as they apply to security (see
  [`networking/`](../networking/README.md))
- [ ] Log analysis at a deeper level
- [ ] Incident-response process notes (structured practice)

## Contents

- [`foundations.md`](foundations.md) — concepts, distilled.
- [`homelab.md`](homelab.md) — VM lab setup and the workarounds nobody
  warns you about.
- [`tryhackme/`](tryhackme/README.md) — rooms worked, notes that stuck.
- [`security-automation.md`](security-automation.md) — Python for
  defensive work.

## Lessons that stuck

- Learn burning houses sober: do attack-side labs **in VMs, isolated**,
  and never point tools at anything you don't own.
- Automation is a defensive superpower: a SIEM you built yourself
  teaches more than a SIEM you installed.
- Oh, and: **no real hostnames, IPs, paths, or credentials in public
  notes.** Generic examples only. Lab network diagrams stay in the lab.
