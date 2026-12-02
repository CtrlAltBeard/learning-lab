# Git & GitHub

Version control as a daily habit, with the scars to prove it.

## Roadmap & progress

- [x] Daily git workflow: clone, branch, commit, push
- [x] Pull-request workflow with review iterations (course exercises)
- [x] Fixing mistakes: restore, revert, rebase basics
- [ ] Interactive rebase without sweating
- [ ] Project-level conventions (semver, tags, releases)

## The mistakes that taught the most

- **VSCodium "Discard Changes" is `git checkout` wearing a friendly
  button.** It eats work permanently. Read what dialogs actually do
  before clicking "yes".
- **Autosave is a lie** in restricted mode — verify the file on disk
  matches what you think you saved before committing.
- **Branch hygiene:** one branch per exercise/feature, PRs stay small.
  A branch with five topics in it is a punishment to review.
- **Commit messages:** the message explains *why*. The diff already
  knows *what*.

## Pull-request workflow (learned via course code review)

1. Branch off main with a descriptive name.
2. Commit in small, reviewable steps.
3. Open the PR early; review comments are teaching, not criticism.
4. Iterate: address feedback in new commits, never force-push under
  an open review unless asked.
5. Reviewers' time is a gift. Small PRs repay it.

## Repo housekeeping rules

- Every repo gets: README (a stranger can follow it), a license,
  and a `.gitignore` **before** the first commit.
- No secrets in history. If something private landed in a commit,
  assume it's public and rotate, even after "removing" it.
- Learning notes live in `learning-lab`; code lives in project repos.
  The split keeps both clean.
