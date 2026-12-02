# Homelab

The lab VMs, setup gotchas, and workarounds that cost me a few evenings.

## Setup

- Hypervisor: GNOME Boxes (simple, fine for two-VM labs).
- Attacker VM: Parrot OS.
- Target VM: Metasploitable (and other deliberately vulnerable images).
- Network: **internal/host-only** networking. The lab VMs can see each
  other and nothing else. This is not negotiable.

## Workarounds & gotchas worth remembering

- **GNOME Boxes won't boot some ISOs other hypervisors handle.** When
  it sulks, check disk bus settings before blaming the ISO.
- **Parrot in a VM:** give it enough RAM or the menus crawl.
- **Snapshot before every lab session.** Rolling back to a clean state
  in 20 seconds encourages the experiments that teach the most.
- **Shared folders between host and lab are an exfiltration path.**
  Keep the wall thick: shared folders stay off for target VMs.
- A fun/thash script split inside the homelab scripts folder keeps
  "serious security tooling" and "weird experiments" from cross-
  contaminating each other's log outputs.

## What the lab is for

- Turning theory (see [`foundations.md`](foundations.md)) into muscle
  memory: reconnaissance, exploitation, then the blue-team mirror —
  detection and hardening.
- Every lab session gets a short write-up in [`../write-ups/`] when the
  lesson is generally useful.

## Ground rules

1. Only attack machines I own, on networks I control.
2. Nothing from the lab touches the internet-facing interface of the
   host. Internal networks only.
3. Lab notes get sanitized before anything lands in a public repo:
  no real hostnames, no real IPs, no credentials.
