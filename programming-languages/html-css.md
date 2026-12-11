# HTML + CSS 🏗️

Structure and presentation. Learned through personal blogs first, now formalized through the HYF course with an accessibility discipline attached.

## Progress so far

* **Personal blogs**, past and current — my original reason for touching markup at all.
* **HYF weeks 1-3**: git + web forms (a full hotel feedback form challenge: radio groups, checkboxes, dropdowns, textarea, typed inputs, submit), accessibility audits (WAVE, Lighthouse, Accessibility Insights, keyboard passes), Lighthouse 100 accessibility on my own pages.
* **In the wild**: a published single-file static site (see [`../projects/`](../projects/)) — pure HTML/CSS/JS, deployed on GitHub Pages.

## Code & command reference

### HTML

* Element: `<tag>content</tag>`, e.g. `<p>hello</p>`.
* Attributes live in the opening tag: `<a href="...">link</a>`, `<img src="..." alt="...">`.
* Decorative image → empty `alt=""`; meaningful image → describe it.
* Headings in order (`h1` → `h2`), one `h1` per page.
* Forms:
  * `<form>` wraps everything; each control gets a `<label for="id">` tied to the control's `id`.
  * `<fieldset>` + `<legend>` groups related controls (e.g. a radio group).
  * Controls: `<input type="text|radio|checkbox|email|number">`, `<select>` + `<option>`, `<textarea>`, `<button type="submit">`.
  * The `name` attribute is what the server actually reads — `?genre=Fantasy` in the address bar is just that variable travelling.

### CSS

* Rule: `selector { property: value; }`, e.g. `p { color: red; }`.
* Class selector `.name`, id selector `#name`.
* Layout toolbox: flexbox for one-dimensional alignment, grid for two-dimensional, media queries for responsive behavior.
* A CSS file is read top to bottom; equal specificity → last rule wins.

### Tooling

* W3C HTML validator — run the result through it before calling markup done.
* Browser DevTools: inspect elements, view the DOM, watch a form POST in the Network tab.
* WAVE, Accessibility Insights FastPass, Lighthouse audit — in that order of a pass.

## Lessons that stuck

* Automated accessibility tools are indicators, not verdicts — and not every real issue is a WCAG failure. Tools find some problems; a human tab-key pass finds the rest.
* Fix one Lighthouse accessibility error, re-run, repeat. 100 is achievable, not aspirational.
* Smart/curly quotes from a word processor break things downstream — strings need straight quotes everywhere.
* A page with zero issues is a result too. When the basic tests pass, move on.
