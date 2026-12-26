# Skinning Cap

A World of Warcraft addon that adds a **Max Lv** readout to the Skinning bar in your professions window, showing the highest mob level your current skill can skin.

![Skinning Cap showing Max Lv 22 on the Skinning bar](.github/assets/skinningcap-screenshot.png)

## Features

- **Max Lv on the Skinning bar**: the highest mob level you can skin, shown where your skill already is.
- **Counts your bonuses**: skill from gear and racials is included.
- **Always current**: updates when your skill changes.
- **Hover for the math**: the tooltip shows the formula and your own numbers.
- **Zero setup**: no options, no slash commands, no saved data.

## How the level is worked out

| Skinning skill | Max mob level |
| --- | --- |
| 1 to 99 | skill / 10 + 10, rounded down |
| 100 and up | skill / 5, rounded down |

For example, 75 skill skins up to level 17 and 225 skill skins up to level 45.

## Install

Get it from [CurseForge](https://www.curseforge.com/wow/addons/skinningcap), or copy this folder into `Interface/AddOns/` as `SkinningCap`.

## Development

One command checks everything that can be checked outside the game, and CI runs the same one. It needs `lua5.1` and `luajit`:

```sh
.claude/skills/verify/verify.sh offline
```

## License

[MIT](LICENSE)
