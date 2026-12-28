# Week 4 — Structuring and Testing Data

Course materials: [preparation](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/2-Structuring%20and%20testing%20data/week4/1-preparation.md) · [lesson plan](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/2-Structuring%20and%20testing%20data/week4/2-lesson-plan.md) · [coursework issues](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data/issues?q=is%3Aissue+state%3Aopen+label%3A%22Week+4%22)

## Topics covered

- Node.js setup, the REPL, variables, functions, scripts, errors, return values
- Reading code top-to-bottom: innermost brackets first, then the call chain
- `Math.random()`, `Math.floor()`, and building a random number in a range: `(max - min + 1) * random`, floor, `+ min`
- String surgery: `slice`, `lastIndexOf`, `substring`, `padStart`, `padEnd`
- Types matter: numbers have no string methods; strings need `Number()` before maths
- Error taxonomy: SyntaxError (file never runs) vs runtime errors (TypeError, ReferenceError/TDZ) vs silent bugs (NaN, swapped values, missing zero-padding)
- Declaration (`let`/`const` on the line) vs reassignment (bare `name = value`)
- The `%` remainder operator: "what doesn't fit in a full group of 60"
- Git workflow for real: fork, branch, commit, push, PR from *my fork* (base = upstream main)

## Project: Sprint 1 coursework

Coursework repo: [Module-Structuring-and-Testing-Data](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data)

- **My work:** branch [sprint-1](https://github.com/CtrlAltBeard/Module-Structuring-and-Testing-Data/tree/sprint-1) on my fork
- **PR:** [#85 — Antwerp | itp-2026-2 | Andy CtrlAltBeard | Sprint 1 | Coursework](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data/pull/85) — 8 commits, ready for review
- **Status:** all mandatory folders done (key exercises, mandatory errors, mandatory interpret); stretch optional; Codewars (issue #3) still to do

## Lessons learned

- `cardNumber.slice(-4)` fails because the number had no quotes, not because slice is broken — check the *type* before the method
- `replaceAll("," "")` with a missing comma is a SyntaxError whose message ("missing )") names the symptom, not the cause
- `12HourClockTime` is illegal because names can't start with a digit; capitals mid-name are fine (camelCase)
- GitHub's "nothing to compare" on a PR usually means you opened it from the wrong repo — open it from your fork, or use the compare URL with `main...YourName:branch`
- JS quirks that bit me: `"10" + 32` glues strings, `"10,000" - "8,543"` is silently `NaN`
- padStart only fires when the string is *shorter* than the target — for "399" it does nothing
