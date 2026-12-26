# Live update

The readout follows the player's skill: it changes after a skill-up, appears only on the Skinning bar, and goes away when the character has no Skinning.

## Sub-features

- `update-open` changes the number when the skill changes while the window is open.
- `update-reopen` shows the current number when the window is opened after a skill change.
- `update-other` leaves the other primary profession's bar without a readout.
- `update-none` shows no readout on a character without Skinning.
- `update-load` works whether the professions window is first opened before or after login finishes, since the window loads on demand.

## How to get to it (user POV)

- Skin a mob that gives a skill-up, with the professions window open or closed, then look at the Skinning bar.
- Open the professions window on a character without Skinning.
- Type `/reload`, then open the professions window for the first time.

## Driving it with verify.sh

Preconditions:

- Baseline. For `update-open` and `update-reopen`, a skinnable corpse that can still give a skill-up.

- **Offline.** `verify.sh offline` prints `ok  a skill-up with the window open updates the readout to Max Lv 21`, `ok  reopening the window shows the new level, Max Lv 31` and `ok  dropping Skinning hides the readout`.
- **Before.** User opens the professions window, reports the skill, presses Print Screen. Run `verify.sh shot`.
- **Skill-up.** User skins until the skill goes up, with the window open, reports the new skill, presses Print Screen. Run `verify.sh shot`. The second image shows the level for the new skill.
- **Other bar.** In either image, the other primary profession's bar has no `Max Lv` text.
- **No Skinning.** User logs a character without Skinning, opens the professions window, presses Print Screen. No bar shows `Max Lv`.
- **Fresh load.** User types `/reload`, opens the professions window once, presses Print Screen. The readout is there on the first open.

## Gotchas

- One skill-up rarely changes the level: below 100 the level moves every 10 points, above it every 5. A proof of `update-open` needs a skill-up that crosses a step, such as 79 to 80 or 104 to 105. Otherwise say the number was expected not to change and that the update was not shown.
- A skill change with the window closed is not drawn until the window opens. That is `update-reopen`, not a bug.
- Getting a skill-up means finding and skinning a mob. The user decides whether to do it; without it, report `update-open` and `update-reopen` as offline only.
- Unlearning Skinning to prove `update-none` costs the character its skill. Use a character that never had it.
