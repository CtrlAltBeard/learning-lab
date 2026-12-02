# Command-line cheatsheet

Curated, opinionated, and short. Commands I reach for weekly, plus the
flags that took me an embarrassing amount of time to discover.

## Navigation & files

```bash
cd -            # back to previous dir (underrated)
ls -lah         # human sizes, hidden files
tree -L 2       # directory overview, 2 levels deep
find . -name "*.log" -mtime +7      # files older than a week
df -h / du -sh *                  # where did my disk go
```

## Searching & text

```bash
grep -rn "pattern" .             # recursive, with line numbers
grep -i -v "^#" config           # case-insensitive, no comments
awk '{print $1}' file            # column surgery
cut -d: -f1 /etc/passwd          # the OG column surgery
sed -i.bak 's/old/new/g' file    # in-place edit, keep a .bak
sort | uniq -c | sort -rn        # frequency count, classic
wc -l                            # line count
```

## Operators & pipes (see also git & scripting notes)

```bash
cmd1 && cmd2     # run 2 only if 1 succeeds
cmd1 || cmd2     # run 2 only if 1 fails
cmd > file 2>&1  # stdout + stderr to file
tee file         # see output AND save it
```

## Processes & system

```bash
ps aux | grep name
kill -9 <pid>                    # the "stop asking" signal
htop                             # got my GPU/disk sanity-check habit from here
journalctl -u service -f         # follow a systemd service log
systemctl status|start|enable    # the daily trio
```

## Network quick hits

```bash
ip a                          # not ifconfig, that era is over
ss -tulpn                     # what's listening
ping -c 3 host
dig +short example.com        # DNS on a diet
curl -I url                   # headers only
```

## Git (the survival set)

```bash
git status -sb
git log --oneline --graph --all
git add -p                    # review every hunk before committing
git commit -m "why"           # message explains why, not what
git restore <file>            # the polite undo; checkout is scarier
```

Full Git notes: [`git/`](../git/README.md)
