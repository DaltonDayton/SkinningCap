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

## Release

The repository secret `CF_API_KEY` is already set. Push an annotated `v*` tag that matches the new `CHANGELOG.md` entry, or open **Actions** → **release** → **Run workflow** and enter an existing tag.

The packager builds the zip from that tag, uploads it to CurseForge project `1838364`, and creates a GitHub release for the same tag. Later tags read the project id from `SkinningCap.toc`. The workflow also passes `-p 1838364` so a tag whose TOC predates that field still uploads.

To package a tag and create only the GitHub release, run the workflow with **skip_curseforge** checked. That path passes `-L` to the packager, which skips the CurseForge upload.

`v1.0.0`, `v1.0.1`, and `v1.0.2` were tagged on `main` before this workflow and the TOC project id landed, so those existing tags will not start a release on their own. Leave the tags where they are. Those versions are already on CurseForge. To add a GitHub release, run the workflow with that tag and **skip_curseforge** checked. That run packages the tagged commit: the zip version is the tag name, and the files are the ones from that tag. Later tags include the metadata now on `main`.

## Development

One command checks everything that can be checked outside the game, and CI runs the same one. It needs `lua5.1` and `luajit`:

```sh
.claude/skills/verify/verify.sh offline
```

## License

[MIT](LICENSE)
