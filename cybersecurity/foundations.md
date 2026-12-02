# Cybersecurity foundations

Distilled notes from the fundamentals phase. No tool worship, just
concepts that get referenced over and over.

## The mental models

- **CIA triad** (Confidentiality, Integrity, Availability): every
  control maps back to at least one letter. If it doesn't, question it.
- **Risk = likelihood × impact.** Security is risk management, not fear
  management.
- **Defense in depth:** one control will fail; layers are the plan.
- **Least privilege:** an account that can't do the thing can't abuse
  the thing.
- **Trust but verify:** logs are verification. Unmonitored systems are
  untrusted systems.

## Crypto basics

- **Hashing ≠ encryption.** Hashes are one-way (integrity), encryption
  is reversible (confidentiality). Never confuse the two in a design.
- Salting passwords isn't optional. Neither is not rolling your own
  crypto.
- Encoding (base64) is not security. It's a costume.

## Practical habits (these are the real "foundations")

1. VM-iso for all attack-side practice (see [`homelab.md`](homelab.md)).
2. Secrets never in code, notes, or commit history. Environment
   variables or a secrets file that lives in `.gitignore`.
3. Backups tested, logs rotated, SSH without passwords. Boring wins.
4. Write down what you'd do when (not if) something breaks — the
   incidentmuscle memory has to be built before the incident.
