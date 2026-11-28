---
name: dunno
description: Use when confused or stuck. Diagnoses whether the gap is attention, knowledge, or requirements. Helps to close the gap.
disable-model-invocation: true
---

# dunno

Confusion is a signal. Find which gap it is. Don't write more code until it's closed.

Find out from which of these three reasons causes the user's confusion:

1. **Attention:** ask the user to say in their own words what we're working on right now. Can't? Re-orient based on `CURRENT_SCOPE.md`.
2. **Knowledge:** ask them to describe the problem or how the thing works. Gaps? Explain at the level they need, no more. Treat the rest as a black box.
3. **Requirements:** ask what they're trying to choose and what their angle is. Unsure? Ask for their top 1-3 criteria, or suggest a prototype.

Name which gap it is. Help closing it. If a decision gets made, log it in `DECISIONS.md`: what, why, and one argument for why they might not do it. Ideas that aren't blockers go to `PARKING.md`.
