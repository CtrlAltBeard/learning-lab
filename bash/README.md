# Bash 💤⚡

The shell: cheatsheets, scripting patterns, and small tools that make
the terminal feel like home.

## Roadmap & progress

- [x] Command-line fundamentals (regex, pipes, redirects, operators)
- [x] Writing multi-step scripts with argument parsing
- [x] Menu scripts, log rotation, backup scripts
- [x] CLI text-adventure game engine
- [ ] Shellcheck-clean scripts as a habit
- [ ] `getopts` mastery, robust error handling patterns
- [ ] Dialog/TUI scripting

## Contents

- [`command-line-cheatsheet.md`](command-line-cheatsheet.md) — the
  commands I actually use, not all the commands.
- [`scripting-patterns.md`](scripting-patterns.md) — arguments, logging,
  traps, backup templates.

## Lessons that stuck

- A script without `set -euo pipefail` is a script that will one day
  delete the wrong thing quietly.
- Timestamped `tar.gz` backups with the date in the filename have saved
  me more pain than any fancy tool.
- Games are a sneaky-good way to learn input handling and state in
  scripts: see the bash game engine in the
  [projects index](../projects/README.md).
