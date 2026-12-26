# Max level readout

A player with Skinning opens the professions window and sees `Max Lv <n>` at the right end of the Skinning bar: the highest mob level their current skill can skin.

## Sub-features

- `readout-shown` puts `Max Lv <n>` on the Skinning bar.
- `readout-number` shows `floor(skill / 10) + 10` below 100 skill and `floor(skill / 5)` from 100 up.
- `readout-bonus` counts skill from gear and racials on top of the trained skill.

## How to get to it (user POV)

- Open the professions window (the Professions tab of the spellbook) on a character that knows Skinning.
- Look at the right end of the Skinning bar.

## Driving it with verify.sh

Preconditions:

- Baseline.

- **Offline.** `verify.sh offline` prints `ok  opening the window shows Max Lv 17 for skill 68 with +5 from gear`.
- **Open.** User opens the professions window and reports the Skinning skill the bar shows, bonus included.
- **Capture.** User presses Print Screen with the window open. Run `verify.sh shot` and open the image.
- **Compare.** The Skinning bar shows `Max Lv <n>`, where `n` is what `Formula.lua` gives for the reported skill plus bonus. No other bar shows the text.
- **Bonus.** If the character has a skinning bonus (a racial, or gear such as a skinning knife enchant), the user reports the trained skill and the bonus separately. The number matches the sum, not the trained skill alone.

## Gotchas

- The bar's own text shows the trained skill. The readout uses trained skill plus bonus, so the two can point at different levels. That is intended.
- Many skill values share a level: 70 and 79 both give 17. A bonus proves itself only when it crosses a step, so say when it does not.
- The readout is drawn one frame after the window opens. A screenshot taken in the same instant as the key press can miss it; have the user wait a moment.
- The addon finds the Skinning slot by the profession name the slot displays. On a non-English client the name comes from the game, so it still matches, but this has only been seen on enUS.
- A character with no bonus cannot cover `readout-bonus`. Report it as not covered.
