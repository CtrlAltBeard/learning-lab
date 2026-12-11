# learning-lab 🧪

One repo, every topic I'm actively learning. This replaces my three earlier learning repos (Linux, Python, Cybersecurity) with a single, organized hub.

> Notes live here. Code lives in its own project repositories — the `projects/` index links to every one of them.

## Why this repo exists

I learn by doing: install it, break it, script it, fix it, write down what happened. This repo is the written-down part. It also doubles as evidence for anyone (including future me and recruiters) who wants to see how I actually work: methodically, publicly, and with a trail of mistakes converted into lessons.

## Map of the lab

| Topic                    | What's inside                                                       | Status      |
| ------------------------ | ------------------------------------------------------------------- | ----------- |
| `linux/`                 | Arch & NixOS installs, desktop theming, daily-driver setup          | 🟢 Active    |
| `bash/`                  | Command line, scripting, CLI games, cheatsheets                     | 🟢 Active    |
| `programming-languages/` | One reference file per language: Python, JS, HTML/CSS, SQL, Bash/fish, Lua, YAML | 🟢 Active |
| `hyf-intro-to-programming/` | Course notes, one file per week: git, forms, SQL, JS fundamentals | 🟢 Active |
| `cybersecurity/`         | TryHackMe, homelab, SIEM, security automation                       | 🟢 Active    |
| `homelab/`               | Home server resurrection, services, backups                        | 🟢 Active    |
| `networking/`            | DNS, core protocols, network tooling                               | 🟡 Growing   |
| `ai/`                    | Agent design, AI-assisted workflows, automation priorities         | 🟡 Growing   |
| `git/`                   | Git/GitHub workflows, PR reviews, branching                         | 🟡 Growing   |
| `termux/`                | Android-side scripting, local LLM experiments                      | 🟡 Growing   |
| `first-steps/`           | Day-one scripts, kept exactly as they were                         | 📎 Snapshot  |
| `projects/`              | Index of my shipped project repos                                   | 🔗 Links out |

## How each topic folder is organized

Every topic folder follows the same shape, so nothing ever depends on memory:

```
topic/
├── README.md          # roadmap + progress for this topic
├── notes/             # distilled knowledge, structured by theme
└── writeups/          # specific exercises, labs, and "what broke today"
```

One exception: `programming-languages/` is flat by design — one language, one markdown file, no subfolders.

## Learning philosophy (a.k.a. the rules I set for myself)

1.  **Notes are written for my future self**, not for applause. If I can't re-learn from a note in a year, it's a bad note.
2.  **Every mistake gets logged**, not deleted. A documented failure is a lesson; a hidden one is a landmine.
3.  **Small, published projects beat big, private ones.** Each project gets its own repo, a README a stranger can follow, and a license.
4.  **No personal data in notes.** No hostnames, paths, keys, or anything that belongs to a specific machine of mine. Generic examples only.

## Progress log

Milestones live in `learning-log.md`, newest first.

## License & reuse

Notes are shared to be useful. Reuse them freely with attribution (MIT license, see LICENSE).
