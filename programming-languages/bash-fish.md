# Bash / fish 🐚

The shell: my daily driver on Arch-based Linux, the admin language of my homelab, and the first language I ever scripted in. Self-contained reference below; deep scripting patterns live in [`../bash/`](../bash/).

## Progress so far

* **Daily driver**: Arch-based Linux with the fish shell as my interactive shell; bash for scripts.
* **Command-line foundations**: OverTheWire Bandit levels 0-10, structured command-line tutorials.
* **Scripting**: multi-step scripts with argument parsing, menu scripts, log rotation, backup scripts, a CLI text-adventure game engine. A published bash repo for music library organization (see [`../projects/`](../projects/)).
* **Homelab admin**: Docker services, rsync backups on a weekly cron schedule, firewall grooming, Samba.

## Code & command reference

### Navigation & inspection

* `pwd` — where am I; `ls` — what's here; `ls -la` — everything, long format.
* `cd folder` — move in; `cd ..` — move up; `cd -` — back to where I was.

### Files & text

* `cat file` — read a file; `head -n 20 file` / `tail -n 20 file` — the ends.
* `echo "text" > file` — write a file (overwrites); `>>` — append.
* `mv file target/`, `cp file target/`, `mkdir -p path/with/parents`, `touch file`, `rm file`.
* `grep "pattern" file` — find lines; `wc -l file` — count lines.
* `find . -type d -empty -delete` — remove all empty directories recursively.
* `sha256sum file` — fingerprint of a file's contents; change one character and the hash changes completely.

### Pipes, redirects, operators

* `cmd1 | cmd2` — pipe one command's output into the next.
* `>` redirects stdout, `2>` stderr, `2>&1` both to one place.
* `&&` — run next only on success; `||` — only on failure; `;` — regardless.

### Scripts

* Shebang first: `#!/usr/bin/env bash`. Then `chmod +x script.sh`, run with `./script.sh`.
* Arguments: `$1`, `$2`, `$@`, `$#`.
* `set -euo pipefail` near the top — exit on error, catch unset variables, fail on the first pipe failure.
* Timestamped archive: `tar -czf backup-$(date +%Y%m%d).tar.gz target/`.
* Scheduled: drop a script in `/etc/cron.weekly/` or use `crontab -e`.

### Git daily loop

* `git clone url`, `git status`, `git add file`, `git commit -m "message"`, `git push`.
* Branches: `git switch -c branchname` (new), `git switch branchname` (existing), `git log --oneline`.
* Fork → clone your fork → branch → push → pull request to the original.

### Docker & server admin (homelab)

* `docker compose up -d` — start the stack; `docker compose logs -f service` — follow logs.
* `docker compose pull` then `up -d` — the update ritual: backup data folder first.
* `rsync -a --delete src/ dest/` — mirror with a panic limiter: `--max-delete=100` stops a bad run from deleting everything.
* `ufw allow from 10.0.0.0/24 to any port 445` — a firewall rule per subnet a client lives on.

### fish notes

* Python venv in fish: `source .venv/bin/activate.fish`.
* Variables: `set -gx VAR value` (no `export`); `set VAR value` for local.
* `&&` and `||` work in modern fish (3+).

## Lessons that stuck

* A script without `set -euo pipefail` is a script that will one day delete the wrong thing quietly.
* Timestamped `tar.gz` backups with the date in the filename have saved me more pain than any fancy tool.
* Preview before destructive: `--dry-run`, `--max-delete`, or a plain `echo` of what *would* happen. The habit carries across languages.
* Read every command before running it; no unexplained flags.
* Games are a sneaky-good way to learn input handling and state in scripts.
