# Screenshot plan

These shots are for the README (`docs/images/<name>.png`) and for the CurseForge description (upload each file on the project's Images tab, then embed it by the URL CurseForge gives). Capture them in the real Forever client.

The repo already has a real crop at `.github/assets/skinningcap-screenshot.png` (1027×187) showing Skinning 112/150 and **Max Lv 22** with the tooltip open. The shots below replace that crop in the README once they exist, and they fill the empty CurseForge gallery.

## Shared setup

- Client: WoW Forever, Interface 16001, with this addon enabled.
- Character: knows Skinning. For the bonus shot, wear gear or a racial that adds Skinning skill. For the two-profession shot, know a second primary profession.
- Place: any zone where the character can stand still with the professions window open. A quiet outdoor spot is enough; the readout does not depend on the zone.
- UI: professions window open, dragged near the center of the screen so the tooltip has room on the right. Close bags, the map, and other large windows.
- Alt+Z: leave the UI visible. These shots need the professions window, which Alt+Z hides along with the rest of the interface. Alt+Z is useful only for a later world shot that needs a clean background.
- Capture: Print Screen at the game's current resolution. Crop to the professions window, plus the tooltip when it is open. Export PNG.
- Size: at least 840 px wide. 840 px wide is the CurseForge-friendly width already used for `.github/assets/skinningcap-screenshot-840.png`. Keep the crop tall enough that both profession rows and the tooltip, when present, are fully in frame.

After each capture, check the number yourself: skill is trained rank plus the green bonus, then `floor(skill / 10) + 10` below 100 and `floor(skill / 5)` from 100 up.

## 1. Max Lv readout

- **What to show**: the professions window with **Max Lv** `<n>` at the right end of the Skinning bar. No tooltip. The bar's own skill text stays visible.
- **Where and how**: character with Skinning, standing still. Open the professions window, wait a moment for the label to appear, then capture. Leave the mouse off the **Max Lv** text.
- **Filename**: `max-lv-readout.png`
- **Size**: crop of the professions window, at least 840 px wide.

## 2. Formula tooltip

- **What to show**: the same window, with the mouse on the **Max Lv** text. The tooltip title is `Max skinnable mob level`. The lines are `Skill 1-99` with `floor(skill / 10) + 10`, `Skill 100+` with `floor(skill / 5)`, and `Your skill <n>` with `level <m>`. `m` matches the readout.
- **Where and how**: same character and window as shot 1. Hover the **Max Lv** text, not the rest of the bar, and capture while the tooltip is open. Keep the window far enough from the right edge that the tooltip stays fully visible.
- **Filename**: `formula-tooltip.png`
- **Size**: crop of the professions window and the tooltip, at least 840 px wide.

## 3. Bonus skill

- **What to show**: the Skinning bar with a visible bonus (the green `+` on the skill text) and **Max Lv** computed from trained skill plus that bonus. If the bonus does not cross a level step, the shot still shows that the readout uses the total; say so in the caption.
- **Where and how**: character with a Skinning bonus from gear or a racial. Open the professions window. Capture with the bonus visible on the bar. Hover is optional; the number on the bar is the point of this shot.
- **Filename**: `bonus-skill.png`
- **Size**: crop of the Skinning bar and the profession header, at least 840 px wide.

## 4. Two professions

- **What to show**: both primary profession bars. Only the Skinning bar has **Max Lv**. The other bar has no readout.
- **Where and how**: character with Skinning and a second primary profession. Open the professions window so both bars are in frame. No tooltip.
- **Filename**: `two-professions.png`
- **Size**: crop of the professions window showing both bars, at least 840 px wide.

## After capture

1. Save the PNGs as `docs/images/max-lv-readout.png`, `docs/images/formula-tooltip.png`, `docs/images/bonus-skill.png`, and `docs/images/two-professions.png`.
2. In the README, remove the placeholder comments above those images.
3. On CurseForge, open the project's Images tab, upload the same files, and replace each `CURSEFORGE_IMAGE_URL_<name>` in `docs/CURSEFORGE_DESCRIPTION.md` with the uploaded image URL.
