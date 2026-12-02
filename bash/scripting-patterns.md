# Bash scripting patterns

Templates and habits that keep scripts from becoming liabilities.

## The preamble every script deserves

```bash
#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'
```

- `set -e`: exit on error, don't just barrel on.
- `-u`: error on unset variables (catches typos).
- `pipefail`: a failed pipe segment fails the whole pipe.
- The `IFS` line: fewer surprise word-splits.

## Arguments

```bash
usage() { echo "Usage: $0 [-v] <target>"; exit 1; }
verbose=0
while getopts ":v" opt; do
  case $opt in
    v) verbose=1 ;;
    *) usage ;;
  esac
done
shift $((OPTIND - 1))
[ $# -eq 1 ] || usage
```

## Logging + timestamps

Everything writes logs with a timestamp; logs are life.

```bash
LOGDIR="$HOME/logs"          # keep machine-specific paths in env/vars
mkdir -p "$LOGDIR"
log() { printf '%s [%s] %s\n' "$(date +%F\ %T)" "$1" "$2" >> "$LOGDIR/script.log"; }
log INFO "started run"
```

## Backups: the pattern that earned its keep

```bash
BACKUP_DIR="${BACKUP_DIR:?Set BACKUP_DIR first}"   # fail loudly if unset
stamp=$(date +%Y%m%d-%H%M)
tar -czf "$BACKUP_DIR/backup-$stamp.tar.gz" "$TARGET"
```

Rules learned the hard way:

1. Manual, monthly, over USB — automation you can't verify is a backup
   you don't have.
2. Restore tests > backup scripts. A backup has never mattered until
   the day it's the only thing that matters.
3. Keep scripts, configs, and package lists in version control, and
   data backups separate from configuration.

## Cleanup traps

```bash
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT   # always clean up, even on failure
```

## Structure for growing scripts

- Scripts over ~100 lines get split: config, functions, main.
- One script, one job; a master runner script calls the others.
- Shellcheck before every commit. No exceptions, no sulking.
