# JavaScript 🟨

The course language: HYF Intro to Programming, weeks 4-5 so far. Very basics, learned properly — types, errors and all.

## Progress so far

* **HYF Intro to Programming**: variables, functions, scripts, errors, return values (week 4); comparisons, assertions and breaking down problems (week 5, in progress). Sprint 1 coursework merged via pull request.
* **Codewars**: first katas; the strict-assertion mindset.
* **Jest** coming in week 6.
* **In the wild**: a published single-file static site (see [`../projects/`](../projects/)) that runs on vanilla JS.

## Code & command reference

### Variables & declarations

* `const` can't be reassigned, `let` can. Reassigning a `const` → TypeError.
* Declaration (`let`/`const` on the line) vs reassignment (bare `name = value`).
* Names can't start with a digit; camelCase is the convention.

### Output & templates

* `console.log(...)` — print for humans. Returns `undefined`; it is not a return value.
* Template literals: backticks with `${...}` inside, e.g. `` `Your lucky day number is: ${randomDay}` ``.

### Strings

* `.length` — how many characters. 8 letters → last index is 7.
* `.slice(start, end)` — from `start` up to but *not including* `end`. One argument = from there to the end. Negative numbers count from the end. `slice(1, -1)` = everything except the first and last character. `slice(-4)` = last four.
* `.split(separator)` — breaks a string into an array; strings only.
* `.indexOf(x)` / `.lastIndexOf(x)`, `.substring(a, b)`, `.trim()`.
* `.padStart(n, "0")` / `.padEnd(n, "0")` — zero-padding. Only fires when the string is *shorter* than the target; for `"399"` it does nothing.
* `.replaceAll(",", "")` — swap every occurrence.

### Math

* `Math.random()` → decimal in [0, 1); `Math.floor(x)` → round down; `Math.round(x)` → nearest.
* Random integer in a range: `Math.floor(Math.random() * (max - min + 1)) + min`.
* `%` — remainder: "what doesn't fit in a full group".

### Types & coercion

* `Number("42")` before doing maths on a string.
* `"10" + 32` glues strings; `"10,000" - "8,543"` is silently `NaN`.
* Numbers have no string methods: `cardNumber.slice(-4)` fails because the number had no quotes, not because slice is broken. Check the *type* before the method.

### Errors

* `SyntaxError` — the file never runs; the parser choked.
* Runtime errors — `TypeError`, `ReferenceError` (TDZ) — happen mid-run.
* Silent bugs — `NaN`, swapped values, missing zero-padding. The worst kind: no message at all.

### Running code

* REPL: `node`, line by line. Script: `node file.js`, whole file.

### Testing basics

* `assert.strictEqual(actual, expected)` — call this function, it must produce exactly this, or scream.
* `describe(...)` / `it(...)` — labels so results read like sentences.
* mocha = the test runner; chai = the assertion library.
* Sample tests = the specification written as code. When a test fails, the output names which `it(...)` broke.

### Assertions & debugging basics

- **Crash vs failed assertion** — a `ReferenceError` stops the whole file at that
  line; nothing after it runs. A failed `console.assert` prints one line and the
  program carries on.
- **Silence is how success looks** — a passing `console.assert` prints nothing.
  End a test file with a `console.log("end of file reached")` receipt:
  receipt visible + no scream = genuinely passed. Silence alone could mean you
  tested nothing.
- **REPL echoes** — the REPL prints what each statement was worth (`undefined`
  for declarations and `console.assert` calls). That echo is not a failure; a
  real failure prints an extra `Assertion failed: ...` line.
- **Names vs words** — `"vanilla"` (quotes) is text; `vanilla` (no quotes) means
  "find something with this name". Bare word + nothing by that name →
  `ReferenceError`. Same error family for variables and functions: a name the
  machine doesn't know.

#### Assertion pattern

```js
const currentOutput = someFunction("input");
const targetOutput = "expected value";
console.assert(
  currentOutput === targetOutput,
  `current output: ${currentOutput}, target output: ${targetOutput}`
);

### Lessons that stuck

* A function uses its parameter, not a global outside it. Globals = reading the neighbour's mail. Works by accident locally, `ReferenceError` on Codewars.
* The error message names the symptom, not the cause: `replaceAll(",","")` with a missing comma reports "missing )" from far away. Read what it names, then look one line up.
* Automated tests judge by output, not by intention — and many correct answers can exist.
