---
name: slice-it
description: Use to pick the first (or next) small slice of the big picture to build. Writes CURRENT_SCOPE.md with definition of done.
disable-model-invocation: true
---

# slice-it

Your goal is to define one small slice, doable in a few hours, one day max, with a small diff based on `BIG_PICTURE.md`.

## Starting point

Offer up to three distinct options, with a recommendation:
  - Biggest risk first
  - Most useful first
  - Unblocks the rest

The user picks it. Ask for their top 1-3 criteria for this slice.

## Size check.

If it won't fit in a day or the diff would be big, split it or shrink the scope.


Write `CURRENT_SCOPE.md`:
  - Slice (one sentence): "From the big picture, we're only doing X now."
  - Why this one
  - Definition of done
  - User stories (only if useful)
  - Happy-path check: concrete steps to run and see the result
  - Out of scope

Unpicked ideas go to `PARKING.md`.
