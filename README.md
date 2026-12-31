# Skinning Cap

Shows the highest mob level your Skinning skill can skin, as **Max Lv** on the Skinning bar.

Skinning Cap is a World of Warcraft addon for the Forever client. The professions window shows your skill. Skinning Cap adds the highest mob level that skill can skin, on the Skinning bar, and keeps that number current when your skill changes.

![Skinning Cap showing Max Lv 22 on the Skinning bar](.github/assets/skinningcap-screenshot.png)

The crop above is a real in-game shot. The files named in [Screenshots](#screenshots) are still waiting to be captured.

## Features

- **Max Lv on the Skinning bar**: the highest mob level you can skin, at the right end of the bar.
- **Counts your bonuses**: skill from gear and racials is included.
- **Always current**: updates when your skill changes. If the professions window is closed, the new number is there the next time you open it.
- **Hover for the math**: the tooltip shows both formulas and your own numbers.
- **Zero setup**: no options, no slash commands, no saved data.

## How the level is worked out

The skill used is trained rank plus bonuses from gear and racials.

| Skinning skill | Max mob level |
| --- | --- |
| 1 to 99 | skill / 10 + 10, rounded down |
| 100 and up | skill / 5, rounded down |

For example, 75 skill skins up to level 17, 112 skill skins up to level 22, and 225 skill skins up to level 45.

## Install

Built for WoW Forever (Interface 16001). Get it from [CurseForge](https://www.curseforge.com/wow/addons/skinningcap).

**CurseForge app**

1. Open the CurseForge app and select World of Warcraft, Forever.
2. Search for Skinning Cap and install it.
3. Start the game and make sure Skinning Cap is ticked on the AddOns list.

**Manual**

1. Download the zip from CurseForge.
2. Extract it so the folder is `Interface/AddOns/SkinningCap`, with `SkinningCap.toc` inside that folder.
3. Start the game, or type `/reload` if it is already running, and make sure Skinning Cap is ticked on the AddOns list.

## Usage

Open the professions window on a character that knows Skinning. **Max Lv** sits at the right end of the Skinning bar. Hover that text for a tooltip titled `Max skinnable mob level`, with the two formulas and a last line for your skill and the level it gives.

There are no slash commands, options, or saved settings. After a manual install with the game already running, `/reload` loads the addon.

## Limitations

- The readout appears only on the Skinning bar in the default professions window. It does not mark mobs in the world, and it does not change what you can skin.
- A character without Skinning shows no readout. The other primary profession's bar is left alone.
- The hover target is the **Max Lv** text. The rest of the bar keeps the game's own tooltip.
- Many skill values share a level. Below 100 skill the level moves every 10 points; from 100 up it moves every 5.
- The addon finds the Skinning bar by the profession name the window displays. That has been seen on an English client.

## Screenshots

These files are placeholders. Capture them as described in [docs/SCREENSHOTS.md](docs/SCREENSHOTS.md).

<!-- PLACEHOLDER: docs/images/max-lv-readout.png is not captured yet -->
![Max Lv on the Skinning bar](docs/images/max-lv-readout.png)

<!-- PLACEHOLDER: docs/images/formula-tooltip.png is not captured yet -->
![Tooltip with the formula and the player's skill](docs/images/formula-tooltip.png)

<!-- PLACEHOLDER: docs/images/bonus-skill.png is not captured yet -->
![Readout counting a Skinning bonus](docs/images/bonus-skill.png)

<!-- PLACEHOLDER: docs/images/two-professions.png is not captured yet -->
![Only the Skinning bar shows Max Lv](docs/images/two-professions.png)

## Releasing

Push a `v*` tag. The `release` workflow packages that tag with the BigWigs packager, uploads the zip to [CurseForge](https://www.curseforge.com/wow/addons/skinningcap) project `1838364`, and creates a GitHub release for the same tag. The workflow uses the `CF_API_KEY` repository secret.

A manual run is **Actions** → **release** → **Run workflow**. Enter an existing `v*` tag. Leave **skip_curseforge** unchecked to upload to CurseForge and create the GitHub release. Check **skip_curseforge** to package the tag and create only the GitHub release.

The packager fills in the addon version from the tag. Later tags read the project id from `SkinningCap.toc`. The workflow also passes `-p 1838364` so a tag whose TOC predates that field still uploads.

`v1.0.0`, `v1.0.1`, and `v1.0.2` were tagged on `main` before this workflow landed, so those tags will not start a release on their own. Leave them where they are. Those versions are already on CurseForge. To add a GitHub release, run the workflow with that tag and **skip_curseforge** checked.

The player-facing CurseForge text is drafted in [docs/CURSEFORGE_DESCRIPTION.md](docs/CURSEFORGE_DESCRIPTION.md).

## Development

One command checks everything that can be checked outside the game, and CI runs the same one. It needs `lua5.1` and `luajit`:

```sh
.claude/skills/verify/verify.sh offline
```

## License

[MIT](LICENSE)
