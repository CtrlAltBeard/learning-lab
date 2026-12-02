# Python 🐍

From fundamentals to automating things that used to take me evenings.

## Roadmap & progress

- [x] Fundamentals course (pyflo.net) + first project
- [x] File & media automation (photo, music, video sorters)
- [x] Simple calculator project
- [x] Cybersecurity automation scripts (see
  [`cybersecurity/`](../cybersecurity/))
- [ ] Error handling & logging done properly
- [ ] Virtual environments + packaging as a habit
- [ ] One CLI tool published to a real project repo

## Where Python shows up in my work

Python is my automation language of choice: file organization, security
tooling, scripting glue Android-side (Termux), and small tools that
grow into real projects — all indexed in
[`projects/`](../projects/README.md).

## Lessons that stuck

- Rename previews before renames: any script that touches many files
  gets a `--dry-run` mode that prints what it *would* do. Data loss
  taught me this; see the photo-library notes for the scar tissue.
- Work on a copy. When processing an entire personal library, first
  copy a sample, run, inspect, then scale up.
- Standard library first: `pathlib`, `shutil`, `argparse`, and
  `logging` cover 90% of my scripts before any third-party package
  gets invited in.
- Print-driven debugging is fine at my level; `logging` levels are the
  next step up, not a rewrite.
