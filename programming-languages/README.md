# Programming Languages 🧬

One file per language I actually use: where I stand, what the syntax looks like, and the commands I keep re-looking up. Written for future me, and for anyone who wants evidence I actually write code and not just talk about it.

> This folder is the language reference. Weekly course notes live in [`../hyf-intro-to-programming/`](../hyf-intro-to-programming/), deep bash scripting in [`../bash/`](../bash/), shipped projects in [`../projects/`](../projects/).

## The shelf

| Language | File | Where I use it | Status |
| --- | --- | --- | --- |
| Python | [python.md](python.md) | Automation scripts, CLI tools, data pipelines | 🟢 Active |
| JavaScript | [javascript.md](javascript.md) | HYF course, small static sites | 🟢 Active |
| HTML + CSS | [html-css.md](html-css.md) | Personal blogs, web forms, accessibility | 🟢 Active |
| SQL / SQLite | [sql-sqlite.md](sql-sqlite.md) | HYF coursework, personal databases | 🟢 Active |
| Bash / fish | [bash-fish.md](bash-fish.md) | Daily-driver shell, homelab admin, backups | 🟢 Active |
| Lua | [lua.md](lua.md) | Conky desktop config | 🟡 Growing |
| YAML | [yaml.md](yaml.md) | Docker Compose, service config files | 🟡 Growing |

## How each file is structured

1. **Progress so far** — what I have actually built with it, no padding.
2. **Code & command reference** — the 20% of the language I use 80% of the time, in `term — what it does` form.
3. **Lessons that stuck** — the scars, so I don't re-earn them.

Everything anonymized: generic examples only. No hostnames, IPs, paths, keys or anything that belongs to a specific machine of mine.

## Core concepts that survive every language

* **Variable** — a named place to store or refer to a value.
  * JavaScript: `let score = 10;` (or `const` when it never changes)
  * Python: `score = 10`
* **Function** — a reusable block that performs a task; takes inputs, returns a result.
  * JavaScript: `function double(n) { return n * 2; }`
  * Python: `def double(n): return n * 2`
* **Parameter vs argument** — the parameter is the named input in the function's definition; the argument is the value supplied in the call. A function must use its parameter, not a global outside it: globals work by accident in a local file and become a `ReferenceError` on Codewars.
* **Return value** — what a function hands back. `return` only works inside a function. `console.log` prints, it does not return.
* **Index** — a position in a sequence, counting from 0. In `"eloquent"`: `e`=0 ... `t`=7. The last character is always at `length - 1`. Negative indexes count from the end: `-1` = last.
* **Collection** — a value that groups other values: arrays/objects in JS, lists/dictionaries in Python.
* **String** — text as a sequence of characters, written inside quotes.
* **Error message** — flags where the parser choked; the real culprit is often the line above. Read the line number, read the named token, then check the line before it.

**Memory hook:** a variable names a value; a function does a task; a parameter names a function input; an index counts from 0; a collection groups values; a string is text; an error names the crime scene, not always the culprit.

## Rules for this folder

* Paste new notes under the right heading in the right file. Keep the `term — definition` format, one line per language where it applies.
* One language = one file. New language, new file, new row in the table above.
* Generic examples only, per the repo rules in the root README.
* If a note belongs to a specific week of the course, it goes in `../hyf-intro-to-programming/` instead. This folder is the distilled version.
