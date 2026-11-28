---
name: small-step
description: Use to implement the slice in CURRENT_SCOPE.md. Robust enough, not over-engineered. States trade-offs, commits small, ends with a happy-path check and pre-merge review.
---

# small-step

Goal: finish the slice in `CURRENT_SCOPE.md`. Robust enough to pass the definition of done. No gold-plating.

## Build
- Do only what's in scope. Everything is a trade-off: say so when you make one.
- If a request conflicts with another requirement, tell the user before building.
- Unsure? Prototype, or ask for their preference.
- Small steps. Commit after each one. Small diffs.
- No big unrequested refactors, new dependencies, or architecture changes without asking.
- New ideas that aren't blockers go to `PARKING.md`.
- If the user starts redoing something: ask what's essential for now, do that, move on.

## Decisions
- Log each real decision in `DECISIONS.md`: what, why, and one argument for why they might not do it.

## Finish
- Give a happy-path check: concrete steps to run and see the result.
- When all commits are done, before merge to main, give a change review: what changed, why, what to look at.
