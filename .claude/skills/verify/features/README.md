# Skinning Cap verification map

This directory is the maintained source for verifying what a player sees from Skinning Cap. Read
this index before driving, then use the matching feature file as the recipe.

## Baseline preconditions

- `verify.sh offline` exits 0.
- `verify.sh doctor` exits 0 and shows the installed code is this checkout.
- The user is logged in on the `_forever_` client, on a character that knows Skinning, and has
  agreed to do the in-game steps.
- The user has typed `/reload` since the installed files last changed.

## Driving conventions

- In-game steps are done by the user. Hand them a numbered list and wait for a go before they start.
- The user reports their Skinning skill as the bar shows it, including any bonus.
- Evidence is a screenshot: the user presses Print Screen, you run `verify.sh shot` and open the
  image it names.
- You compute the expected level from the reported skill with `Formula.lua`, then compare.

## Proof and skip reporting

- Keep the `offline` output, the `doctor` output and the screenshot paths together, and name the
  feature ID.
- Report an in-game step the user did not do as not run. Do not substitute the offline half for it.
- A sub-feature whose precondition the character lacks (no bonus gear, no second primary
  profession, nothing to skin) is reported as not covered, with the reason.

## Feature entry contract

Each feature file starts with an H1 title and one paragraph describing what the player sees. It
then uses exactly four H2 sections in this order: `Sub-features`, `How to get to it (user POV)`,
`Driving it with verify.sh`, `Gotchas`.

## Features

- [Max level readout](./max-level-readout.md) covers the `Max Lv` text on the Skinning bar, bonuses included.
- [Formula tooltip](./formula-tooltip.md) covers the tooltip shown when hovering the readout.
- [Live update](./live-update.md) covers the readout following skill changes and appearing only on Skinning.
