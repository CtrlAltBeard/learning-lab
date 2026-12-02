# learning-lab 🧪

One repo, every topic I'm actively learning. This replaces my three earlier
learning repos (Linux, Python, Cybersecurity) with a single, organized hub.

> Notes live here. Code lives in its own project repositories — the
> [`projects/`](projects/README.md) index links to every one of them.

## Why this repo exists

I learn by doing: install it, break it, script it, fix it, write down what
happened. This repo is the written-down part. It also doubles as evidence for
anyone (including future me and recruiters) who wants to see how I actually
work: methodically, publicly, and with a trail of mistakes converted into
lessons.

## Map of the lab

| Topic | What's inside | Status |
|---|---|---|
| [`linux/`](linux/) | Arch & NixOS installs, desktop theming, daily-driver setup | 🟢 Active |
| [`bash/`](bash/) | Command line, scripting, CLI games, cheatsheets | 🟢 Active |
| [`python/`](python/) | Fundamentals, automation scripts, projects | 🟢 Active |
| [`cybersecurity/`](cybersecurity/) | TryHackMe, homelab, SIEM, security automation | 🟢 Active |
| [`networking/`](networking/) | DNS, core protocols, network tooling | 🟡 Growing |
| [`web/`](web/) | Programming course notes: git, HTML/CSS, web forms | 🟢 Active |
| [`ai/`](ai/) | Agent design, AI-assisted workflows, automation priorities | 🟡 Growing |
| [`git/`](git/) | Git/GitHub workflows, PR reviews, branching | 🟡 Growing |
| [`projects/`](projects/) | Index of my shipped project repos | 🔗 Links out |

## How each topic folder is organized

Every topic folder follows the same shape, so nothing ever depends on memory:

```
topic/
├── README.md          # roadmap + progress for this topic
├── notes/             # distilled knowledge, structured by theme
└── writeups/          # specific exercises, labs, and "what broke today"
```

## Learning philosophy (a.k.a. the rules I set for myself)

1. **Notes are written for my future self**, not for applause. If I can't
   re-learn from a note in a year, it's a bad note.
2. **Every mistake gets logged**, not deleted. A documented failure is a
   lesson; a hidden one is a landmine.
3. **Small, published projects beat big, private ones.** Each project gets
   its own repo, a README a stranger can follow, and a license.
4. **No personal data in notes.** No hostnames, paths, keys, or anything
   that belongs to a specific machine of mine. Generic examples only.

## Progress log

Milestones live in [`learning-log.md`](learning-log.md), newest first.

## License & reuse

Notes are shared to be useful. Reuse them freely with attribution (MIT
license, see [LICENSE](LICENSE)).
