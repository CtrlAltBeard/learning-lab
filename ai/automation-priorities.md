# Automation priorities

Rule of thumb: automate what you do weekly before what you do yearly.
This is the ranked list that keeps my automation itch pointed at
things that matter.

## Tier 1 — built or building

1. **Backups, verified:** tar.gz with timestamps, scripted, and
   verified as readable. (Done; maintained as a habit.)
2. **Log monitoring + alerting** on my own machines (SIEM-lite).
3. **Media library organization:** photos/music/videos sorted by
   year/month, duplicates flagged, compression optional. (Done; see
   [`../projects/`](../projects/README.md).)

## Tier 2 — next up

4. **Termux sync:** scripts, configs, package lists backed up to
   the laptop automatically (Syncthing folder).
5. **DNS + service checker** as a scheduled pre-flight, plus weekly
   email/chat summary.

## Tier 3 — someday

6. Self-hosted dashboard aggregating logs from the above
   (one script to run them all, one dashboard to rule them).
7. Auto-tagging photo library (location/date smart albums).

## Lessons applied

- Manual monthly USB backups stay manual. Verifiable > clever.
- Every automation gets a log with timestamps. If it doesn't write
  logs, it doesn't exist.
- Don't automate a process you haven't done by hand at least three
  times.
