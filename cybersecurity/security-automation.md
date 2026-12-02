# Security automation with Python

Defensive work where scripting beats clicking. Each of these grew into
or lives beside a project repo — see [`../projects/`](../projects/README.md).

## Areas covered so far

- **Log monitoring:** watch services and system logs on a schedule,
  flag lines matching risk patterns, alert instead of hoping someone
  reads the logs eventually.
- **DNS checking tool:** script that verifies DNS records resolve as
  expected — a trust-but-verify habit for anything with a hostname.
  (Improvement backlog: better failure reporting, anonymizable output
  for sharing.)
- **Backup verification:** tar.gz + timestamps, plus checks that the
  archive is actually readable. Verified backups only.

## The SIEM prototype

Built a minimal SIEM on Android via Termux: structured log collection,
a small rules layer, monitoring scripts, and logs bucketed separately
from the "just for fun" scripts. Full code + architecture notes live
in their own project repo (termux-siem).

Takeaways:

- Building a SIEM from scrap teaches you what commercial ones are
  actually doing under the hood: collection, normalization, rules,
  alerting. None of it is magic; all of it is plumbing.
- Separation of concerns applies at the folder level too: monitoring
  scripts, logs, and fun scripts in different directories keeps the
  alerting signal-to-noise survivable.
- A dashboard ambitions list exists; the logs are the real asset.

## Code hygiene rules for security scripts

1. No credentials in code, ever. Env vars + `.gitignore`.
2. No real targets, hostnames, or IPs in the public version. Ship an
   anonymized example config.
3. Dry-run/verbose flags on anything that deletes or changes state.
4. Logs from tools get their own directory; they will outgrow
   everything else, plan for rotation.
