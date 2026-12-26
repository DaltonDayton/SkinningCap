# Formula tooltip

A player hovers the `Max Lv` readout and gets a tooltip that shows both formulas and their own numbers.

## Sub-features

- `tooltip-shown` opens a tooltip titled `Max skinnable mob level` to the right of the readout.
- `tooltip-formulas` lists `Skill 1-99` with `floor(skill / 10) + 10` and `Skill 100+` with `floor(skill / 5)`.
- `tooltip-own` shows `Your skill <n>` with `level <m>`, using the same skill as the readout.
- `tooltip-hidden` closes the tooltip when the mouse leaves.

## How to get to it (user POV)

- Open the professions window on a character that knows Skinning.
- Move the mouse over the `Max Lv <n>` text on the Skinning bar.

## Driving it with verify.sh

Preconditions:

- Baseline, and the readout is visible.

- **Offline.** `verify.sh offline` prints the four `tooltip` lines and `ok  moving off hides the tooltip`.
- **Hover.** User holds the mouse on the `Max Lv` text and presses Print Screen. Run `verify.sh shot` and open the image.
- **Compare.** The tooltip has the title and the two formula lines above, and a last line `Your skill <n>` and `level <m>`. `n` is the reported skill plus bonus and `m` equals the number in the readout.
- **Leave.** User moves the mouse away and presses Print Screen. The second image shows no tooltip.

## Gotchas

- The hover target is only as wide as the text. Hovering the rest of the bar shows the game's own tooltip or none, which is not a failure.
- The readout sits ten frame levels above the bar so the bar's own overlay does not take the hover. If the tooltip never appears in the game while the offline check passes, suspect that overlay.
- The tooltip opens to the right. With the window at the right edge of the screen the game moves it; it should still be fully visible.
