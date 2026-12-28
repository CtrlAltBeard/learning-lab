# Week 5 — Structuring and Testing Data

Course materials: [preparation](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/2-Structuring%20and%20testing%20data/week5/1-preparation.md) · [lesson plan](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/2-Structuring%20and%20testing%20data/week5/2-lesson-plan.md) · [coursework issues](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data/issues?q=is%3Aissue+state%3Aopen+label%3A%22Week+5%22)

## Topics covered

- Arguments and parameters: values arrive through parameters, at the call. No parameter, no mailbox: the value is silently dropped at the door
- `return` hands the value over; `console.log` only shouts into the room. A function that logs without returning hands back `undefined`
- Scope is a one-way mirror: inside a function I see my own names plus everything outside; outside cannot see in
- Function definitions are mute: they register, not run. Definitions must exist before the call runs; the order between definitions is free
- Functions call functions: a chain of handovers, each call with its own mailbox in and a value out (the call stack shows who called whom, both alive at once)
- The `%` remainder operator: what dangles after taking out whole groups. When the left number is smaller than the right, the answer is the left number
- Rounding to decimal places: `Math.round(x * 10) / 10`. Shift the decimal, round, shift back. Same idiom for two decimals: 100
- String tools: `slice(-1)` counts from the end (position, not subtraction); `replace` swaps only the first match, `replaceAll` swaps every one; `padStart`/`padEnd` for padding
- Data validation: the guard goes after the conversion, before the recipe. NaN slips through every comparison silently, and one guard rarely covers the whole frontier (`Number.isNaN` catches `"twenty"` but not `"-1"`; the negative needs its own check)
- Testing with `console.assert`: hand-compute the target output first, assert, read failures as bug reports with evidence attached. A quiet assert is a passing test: silence is green
- Paper trace versus machine verdict: when paper and terminal disagree, the paper is usually where the lie is. Python Tutor and the call stack are the referees
- `sed` cannot count; `awk` can. Renumber-by-position jobs get a block counter in awk
- Style: `const` for values that never change, `let` for values that do; dead code gets deleted; Prettier for formatting (met, not yet adopted)

## Project: Sprint 2 coursework

Coursework repo: [Module-Structuring-and-Testing-Data](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data)

- **My work:** branch [sprint-2](https://github.com/CtrlAltBeard/Module-Structuring-and-Testing-Data/tree/sprint-2) on my fork
- **PR:** <!-- paste the PR link once opened -->
- **Status:** all five folders done: key-errors, mandatory-debug, mandatory-implement, mandatory-interpret, stretch-extend. The stretch clock runs 11 asserts, all silent (green)

## Lessons learned

- `slice(-1)` is a position counted from the end, not a subtraction. The last digit of `"103"` is `"3"`
- An empty parameter slot is the sneakiest crime: legal, silent, and the arguments are dropped without complaint. The function then reads whatever sits outside its walls (the global noticeboard, `const num = 103`)
- `replace(" ", "_")` passes the one-space example and betrays the three-space one. Test every example in the spec: the trap hides in the second
- `Math.round` alone gives whole numbers; the idiom for one decimal is times 10, round, divide by 10. I can derive it for any number of decimals now
- `1 % 60 = 1`: nothing whole fits, so all of it dangles. The machine's `00:01:01` contradicted my paper trace at exactly the modulo line
- `num` in `pad` and `seconds` in `formatTimeDisplay` are different mailboxes: 61 never reaches `pad`. When the machine meets `pad(X)`, `num` becomes X, and that is all "value assigned to num" ever asks
- Redeclaring a `const` in the same scope is a SyntaxError and the file is dead on arrival: no line runs, not even the last `console.log`
- `NaN > 12` is false, so garbage sails through every branch and lands in the fall-through. The guard goes after the conversion, before the recipe
- A pm branch that hardcodes `:00` does not compute minutes, it drops them. Bugs hide in the branch nobody tests (`"19:37"`)
- `awk` with a block counter when the same text needs different numbers; `sed` when a plain search-and-replace will do
- Every silent bug this week was caught by one ritual: predict on paper first, run second, read the disagreement as evidence
