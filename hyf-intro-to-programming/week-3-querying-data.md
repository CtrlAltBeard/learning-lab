# Week 3 — Querying Data, Considering Presentation

Course materials: [preparation](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/1-Onboarding/Week%203/preparation.md) · [lesson plan](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/1-Onboarding/Week%203/lesson-plan.md) · [coursework](https://github.com/HackYourFutureBelgium/Intro-to-Programming/blob/main/1-Onboarding/Week%203/coursework.md)

**Status:** 🚧 in progress

## Preparation

Accessibility testing tools, ahead of the Devtools exercise:

- 🎥 [Introduction to WAVE](https://www.youtube.com/watch?v=ITUDiTgAZY0&t=377s)
- 📘 [How to Test Web Accessibility Using the WAVE Tool](https://accessibly-speaking.hashnode.dev/how-to-test-web-accessibility-using-the-wave-tool-a-beginners-guide)
- 📘 [Introduction to Lighthouse](https://developer.chrome.com/docs/lighthouse/overview)
- 📘 [Understanding Lighthouse Accessibility Audit Reports (DebugBear)](https://www.debugbear.com/blog/lighthouse-accessibility)
- 🎥 [Intro to Chrome DevTools](https://www.youtube.com/watch?v=t1c5tNPpXjs)
- 📘 [Get started with viewing and changing the DOM](https://developer.chrome.com/docs/devtools/dom/)

Also in the prep: interview introductions with the **Present-Past-Future** model (1–2 minute pitch, matched to the role).

## Exercise: Record a goose sighting

[The exercise](https://record-a-goose.onrender.com/) — a fictional goose-sighting service built on the GOV.UK Design System (source: [ministryofjustice/record-a-goose-sighting](https://github.com/ministryofjustice/record-a-goose-sighting)). The design system is accessible out of the box, but the implementation misuses it: find as many issues as possible in ~20 minutes, using this order:

1. Tab-key pass (keyboard access, focus visibility and order)
2. WAVE — structural errors and alerts
3. WAVE — colour contrast tab
4. Accessibility Insights — FastPass advice
5. Lighthouse — confirm, and note what it *doesn't* catch

Record findings on the [worksheet](https://record-a-goose.onrender.com/steps/worksheet) (issue / impact on users / fix), then self-grade against the [answers](https://record-a-goose.onrender.com/steps/answers). Key takeaway: some issues aren't WCAG failures but still hurt users — automated tools find some problems, humans find the rest.

## Lesson topics (attended online)

- How browsers and servers communicate: DNS, ports, TCP, HTTP requests and responses, status codes, querystrings, cookies, localhost/loopback
- Lighthouse accessibility audits — CYF requires **100 for Accessibility** on every page ([guide](https://curriculum.codeyourfuture.io/guides/testing/lighthouse/)): fix one error, re-run, repeat
- Form Dojo ([live site](https://ca-form-dojo.bluecliff-65aa4dea.northeurope.azurecontainerapps.io/) · [repo](https://github.com/HackYourFutureBelgium/form-dojo)): plain HTML/CSS form tasks (add fields, fix labels, change styling), submissions saved by a hardened .NET backend to Azure Table Storage and shown on a public page
- First SQL: `SELECT` / `FROM` / `WHERE` with `=`, `<`, `>` — practice on [SQL Practice (select statements)](https://www.sql-practice.online/?mode=scenario&category=select-statements&engine=core-sql), reference: [W3Schools SQL SELECT](https://www.w3schools.com/sql/sql_select.asp)

## Practice repo: SQL and Web Basics

[HackYourFutureBelgium/hyf-itp-sql-exercises](https://github.com/HackYourFutureBelgium/hyf-itp-sql-exercises) — a small local website (Node.js, `npm start`, port 3000) to practice SQL and see how information moves between pages: SQL practice against a `books` table (6 exercises), a querystring page, an add-a-book form, and a cookie-viewing home page. Answers are checked by comparing result rows, not query text.

## Coursework

- [Module-Onboarding #10 — Prepare for the Devtools exercise](https://github.com/HackYourFutureBelgium/Module-Onboarding/issues/10): Chrome with DevTools, a ChatGPT account, prep studied

## My work

- [ ] Record a goose sighting: 20-minute hunt, worksheet filled in, self-graded against the answers
- [ ] SQL Practice: complete the 12 select-statement scenarios
- [ ] Run hyf-itp-sql-exercises locally; watch a form POST in the DevTools Network tab; find the querystring and cookie handling in `server.js`
- [ ] Run Lighthouse on my own pages; fix to 100 accessibility
- [ ] Draft my Present-Past-Future interview introduction

## Lessons learned

- Automated accessibility tools (WAVE, Lighthouse, Accessibility Insights) are indicators, not verdicts — and not every real issue is a WCAG failure
- A page with zero issues is a result too: when the basic tests pass, move on
- Smart/curly quotes from Slack (or any word processor) break SQL — strings need straight single quotes
- Querystrings, form `name` attributes and cookies are the visible plumbing between pages: `?genre=Fantasy` in the address bar is just a variable the server reads
- Status codes tell the server's mood: 200 OK, 303 see other (after a form POST), 404 not found, 429 too many requests (Form Dojo's rate limiter)
- SQL answers are judged by result rows, not exact wording — many correct answers can exist