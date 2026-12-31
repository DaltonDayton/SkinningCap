# Skinning Cap

See the highest mob level you can skin, right on the Skinning bar.

The professions window shows your Skinning skill. Skinning Cap adds **Max Lv** to the Skinning bar: the highest mob level that skill can skin, counting gear and racials. Hover the number for the formula.

<!-- IMAGE PLACEHOLDER: upload docs/images/max-lv-readout.png on the CurseForge project's Images tab, then replace CURSEFORGE_IMAGE_URL_max-lv-readout with that image's URL. Do not invent a URL. -->
![Max Lv on the Skinning bar](CURSEFORGE_IMAGE_URL_max-lv-readout)

## Features

- **Max Lv on the Skinning bar**: the highest mob level you can skin, shown where your skill already is.
- **Counts your bonuses**: skill from gear and racials is included, so the number matches what you can actually skin.
- **Always current**: updates when your skill changes. If the professions window is closed, the new number is there the next time you open it.
- **Hover for the math**: the tooltip shows the formula and your own numbers.
- **Zero setup**: no options, no slash commands, no saved data. Install it and open your professions window.

<!-- IMAGE PLACEHOLDER: upload docs/images/formula-tooltip.png on the CurseForge project's Images tab, then replace CURSEFORGE_IMAGE_URL_formula-tooltip with that image's URL. Do not invent a URL. -->
![Tooltip with the formula and your skill](CURSEFORGE_IMAGE_URL_formula-tooltip)

## How the level is worked out

The skill used is trained rank plus bonuses from gear and racials.

| Skinning skill | Max mob level |
| --- | --- |
| 1 to 99 | skill / 10 + 10, rounded down |
| 100 and up | skill / 5, rounded down |

For example, 75 skill skins up to level 17, 112 skill skins up to level 22, and 225 skill skins up to level 45.

## How to use it

1. Install Skinning Cap and log in on a character that knows Skinning.
2. Open the professions window.
3. Read **Max Lv** at the right end of the Skinning bar.
4. Hover that text to see the formula and your own numbers.

<!-- IMAGE PLACEHOLDER: upload docs/images/bonus-skill.png on the CurseForge project's Images tab, then replace CURSEFORGE_IMAGE_URL_bonus-skill with that image's URL. Do not invent a URL. -->
![Readout counting a Skinning bonus](CURSEFORGE_IMAGE_URL_bonus-skill)

<!-- IMAGE PLACEHOLDER: upload docs/images/two-professions.png on the CurseForge project's Images tab, then replace CURSEFORGE_IMAGE_URL_two-professions with that image's URL. Do not invent a URL. -->
![Only the Skinning bar shows Max Lv](CURSEFORGE_IMAGE_URL_two-professions)

## Commands

There are no slash commands, options, or saved settings.

## Good to know

- Built for WoW Forever. It only adds a label to the default professions window.
- A character without Skinning shows no readout. The other primary profession's bar is left alone.
- Hover the **Max Lv** text itself. The rest of the bar keeps the game's own tooltip.
- The readout does not mark mobs in the world, and it does not change what you can skin.

## Source and bugs

- Source: [github.com/DaltonDayton/SkinningCap](https://github.com/DaltonDayton/SkinningCap)
- Bugs and requests: [github.com/DaltonDayton/SkinningCap/issues](https://github.com/DaltonDayton/SkinningCap/issues)
