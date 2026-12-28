# Week 6 — Structuring and Testing Data

Course materials: preparation · lesson plan · coursework issues

## Topics covered

*   Statements versus expressions: an expression is a question the machine answers silently. `password.length >= 5` already evaluates to true or false; you never write "is true" and never assign a result to it
*   Arguments and parameters, second pass: the test file supplies the samples, the function only ever touches the parameter. Hardcoding a sample inside the function makes it answer the same question for every caller forever
*   Scope and hoisting: definitions register before the code runs, mute until called. The order between definitions is free; the call must find them alive
*   The call stack: every call gets its own mailbox in and a value out, both frames alive at once while the handover happens
*   `return` hands the value over; `throw` fires an error signal instead. `getCardValue` throws `Invalid card rank.` for junk and ranks below 2: some inputs have no honest answer, and pretending they do is worse than an error
*   Guard clauses: one `if` per rule, the condition asks the negative question (rule broken?), the body is `return false`. Survive every guard and the last line says `return true`. The corridor of doors: the first broken rule ejects the call
*   Why guards fire on broken rules, not passing ones: `if (fine) return true` stops at the first rule that passes and never checks the rest. One rule passing is not a verdict; every rule surviving is
*   Jest: `test()`, `expect().toBe()`, `.toThrow()` for invalid input. Suite runs with `npm test`. Arrange, Act, Assert: set up the input, run the function, check the result, same three phases in every test
*   TDD: write the test first, run it against a stub, watch it fail red, then implement until green, refactor after. Red proves the test can fail; green you never saw red from proves nothing
*   Loop anatomy, from `find`: the finger (`index++`), the boundary guard (`index < str.length`, never step off the end of the roof), and two exits: the work exit (`return index`) and the failure exit (`return -1`)
*   Sentinel values: every real position is zero or positive, so `-1` is the one number that can only mean not found. An unforgeable "honest no" (grep's exit code 1 is the same idea in a costume)
*   Regex character classes: `[A-Z]` is a bag of characters, not a list, no separators. A hyphen inside a class is a range, "through": `!-#` means from `!` to `#`, which is how `A-Z` works. A backslash means "the next character literally", needed approximately never in this course
*   `.test()` is the regex tool, `includes` is the array tool. `[0-3]` without slashes is not a regex, it is arithmetic, the array `[-3]`
*   The modulo rule for ordinals: `% 10` picks the last digit, `% 100` catches the 11th-13th teens, one rule instead of a chain of specific cases, so it answers 21st, 113th, 2024th without case-by-case code

## Project: Sprint 3 coursework

Coursework repo: Module-Structuring-and-Testing-Data

*   **My work:** branch coursework/sprint-3-implement-and-rewrite on my fork
*   **PR:** [Sprint 3: module structuring and testing data](https://github.com/HackYourFutureBelgium/Module-Structuring-and-Testing-Data/pull/91)
*   **Status:** all three folders done, nine commits: implement (`getAngleType`, `isProperFraction`, `getCardValue` with console.assert tests), rewrite-tests-with-jest (same three functions re-tested in Jest, including `.toThrow`), practice-tdd (`countChar`, `repeat`, `getOrdinalNumber`, red before green). Stretch: `find` traced with the a-d answers, password-validator with all six rules and seven isolated tests green. card-validator skipped: stretch is optional and the holidays had a vote

## Lessons learned

*   The two clean lines of the sprint. `isProperFraction` collapsed into one line: compare absolute values, and the sign cases vanish, negatives and positives handled in the same stroke. `getAngleType` extracted its bounds check into an `isWithinRange` helper: each branch reads like the spec sentence instead of repeating comparison noise
*   A test description is a contract. I shipped a duplicate test labeled as a case it did not test and deleted it: the suite count dropped by one and became honest
*   The `aaaaa` coincidence: a test that passes against the stub for the wrong reason proves nothing. Make the failing case first, a count of a character that is not in the string, and watch that one go red
*   When the spec grows, old tests die honestly: adding the symbol rule killed the old positive password, and that red was correct. Predict which test will die before running, then watch the prediction land
*   Test isolation: each negative test breaks exactly one rule and satisfies the rest, one flaw per password. My old-password array entries had to be valid passwords in every other way, or the test died at an earlier door and proved nothing about the array guard
*   The corridor predicts outcomes: with a broken guard deep in the function, only the positive test crashed, because the negatives never walked that far. Reading which tests failed told me where the break was
*   Backticks make dead text; the inside of `if ( )` is live code. `password === is true` was three category errors at once: comparing a string to a boolean, quoting code, and describing what the machine already answers
*   `!` flips the question: "contains an uppercase" becomes "does not contain an uppercase", which is what a guard needs, the rule broken, not the rule satisfied
*   Error messages are diagnoses, read them top to bottom: `ReferenceError: password is not defined` named the variable I typo'd. `[-3].test is not a function` showed the machine's own arithmetic (`[0 - 3]`). `Range out of order in character class` was my hyphen-as-separator, decoded
*   A green from the wrong tool is noise wearing a costume. Only the real runner counts: Jest says true, everything else says nothing
*   The PR workflow, corrected once and permanent now: forks hold the work, upstream receives the submission. Push to `origin`, open the PR against `HackYourFutureBelgium:main` with compare-across-forks, and the PR number is a per-repository counter, so #1 on my fork meant a young repo, not a mistake
*   Predict on paper first, run second, read the disagreement as evidence. Still the ritual.
