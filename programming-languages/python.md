# Python 🐍

From fundamentals to automating things that used to take me evenings. My automation language of choice: file organization, security tooling, scripting glue Android-side, and small tools that grow into real projects.

## Progress so far

* **Fundamentals course** (pyflo.net track) completed, first project done, first flag exercise solved.
* **Media automation**: sorters for photos, music and videos working on real libraries — organize, deduplicate, compress.
* **Android-side scripting** (Termux): log collection and monitoring scripts, structured timestamped backups.
* **A personal data pipeline** — the biggest thing I've built in Python: fetch → parse → translate → store in SQLite, with a human review step and a read-only QA script that audits the database. Involves API fetching, big-XML streaming parse, a spellchecker as a data gate, local machine translation, and graceful fallbacks when a source is unavailable.
* **Small GUI and utility scripts**: a tkinter multi-tool, an API-driven currency converter.
* **Virtual environments as a habit** — PEP 668 (externally-managed environments) makes them mandatory on Arch-type systems anyway.

## Code & command reference

### Basics

* `def name(param):` then an indented body. No braces; indentation *is* the structure.
* `print(...)` prints. `return` hands a value back. No semicolons needed.
* f-strings: `f"{name} scored {score}"`.
* `if` / `elif` / `else`, `for item in list:`, `while cond:`.
* try/except: `try: ... except ValueError as e: print(e)`.
* List comprehension: `[n * 2 for n in numbers if n > 0]`.

### The standard library that covers 90% of my scripts

* `pathlib` — `Path("~/some/dir").expanduser()`, `.glob("*.jpg")`, `.iterdir()`, `.exists()`.
* `shutil` — `copy2(src, dst)`, `move(src, dst)`, `rmtree(dir)`.
* `argparse` — CLI arguments; every destructive script gets a `--dry-run` flag that prints what it *would* do.
* `logging` — `logging.basicConfig(level=logging.INFO)`; the step up from print-debugging, not a rewrite.
* `sqlite3` — see [sql-sqlite.md](sql-sqlite.md).
* `json`, `csv` — reading and writing structured data.
* `xml.etree.ElementTree.iterparse` — streaming parse for XML files too big to hold in memory.
* `subprocess` — calling out to shell commands when the shell does it better.
* Third-party when needed: `requests` for HTTP.

### Running things

* `python script.py` — run a file; `python` alone — the REPL, line by line.
* `python -m venv .venv` — create a project venv.
* `source .venv/bin/activate` (bash) / `source .venv/bin/activate.fish` (fish).
* `pip install -r requirements.txt` — install the project's deps inside the venv.
* `python -m py_compile script.py` or `ast.parse(source)` — syntax probe before running. After pasting code from anywhere: probe is proof.

## Lessons that stuck

* **Rename previews before renames.** Any script that touches many files gets a `--dry-run` mode that prints what it *would* do. Data loss taught me this; see the photo-library notes for the scar tissue.
* **Work on a copy.** When processing an entire personal library: copy a sample, run, inspect, then scale up.
* **Standard library first.** `pathlib`, `shutil`, `argparse`, `logging` cover 90% of my scripts before any third-party package gets invited in.
* **Commit to the database per record.** A script that commits after every unit of work is interrupt-proof: a crash loses one record, not the whole run.
* **One writer per database.** Never run the same script against a database file that syncs between machines; two writers over a syncing folder scramble it. One machine per session.
* **Print-driven debugging is fine at my level.** `logging` levels are the next step up, not a rewrite.

## Roadmap from here

* Error handling & logging done properly.
* Packaging as a habit (`pyproject.toml`).
* One CLI tool published to a real project repo.
* First steps into security automation: see `../cybersecurity/`.
