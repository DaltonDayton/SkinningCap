---
name: verify
description: Verify the Skinning Cap World of Warcraft addon (a "Max Lv" readout and tooltip on the Skinning bar of the professions window, on the _forever_ client). Use after any change to its Lua or .toc, or when asked whether the readout shows the right level. Runs the offline tests against a fake client, then reads a screenshot the user takes in the real game.
---

# Verify Skinning Cap

Skinning Cap runs inside the WoW `_forever_` client and draws on the professions window. It has no
slash commands, no options and no saved data, so the game writes no file that shows what it did.
An agent cannot type into the game. A real proof has two halves: the user does the in-game steps
you hand them and presses Print Screen, and you read the screenshot. The offline half runs the
addon against a fake client and proves logic only. Never report the readout as working in the game
on the strength of the offline half.

All commands run from the addon root. The helper is `.claude/skills/verify/verify.sh`.

## Launch

There is nothing to start for the offline half:

```
.claude/skills/verify/verify.sh offline
```

It syntax-checks every file in `SkinningCap.toc` with `luajit`, runs `tests/formula_test.lua`, and
runs `.claude/skills/verify/smoke.lua`, all on `lua5.1` (the game runs Lua 5.1). It then checks
the release: the files the packager would zip are exactly the `.toc`, the files it loads and
`SHIP_EXTRA` in `verify.sh`, and a change to any of them since the last `v*` tag comes with a new
top entry in `CHANGELOG.md`. Ready means the last line is `exit 0`. CI runs the same command
(`.github/workflows/verify.yml`).

The real client is the user's own game session. Do not launch, close or restart it. The game loads
the addon from `Interface/AddOns/SkinningCap` under the `_forever_` folder. On this machine that
folder is a copy of a packaged release, not a symlink, so an edit in this checkout is not in the
game until the changed `.lua` files are copied there. Copying into the game folder changes the
user's install: ask first. After the copy, the user types `/reload`.

## Doctor

```
.claude/skills/verify/verify.sh doctor
```

Read-only. It answers whether the game is worth driving: the installed addon is this checkout
(a symlink, or a copy whose `.lua` files are identical), every file in the `.toc` exists, the
`## Interface` number matches the installed client build, whether the game is running, and the
newest screenshot. Run it first, and again whenever a result looks wrong. A `FAIL installed ...
differs` line means the game runs other code than the code you are verifying: stop and sort that
out before asking the user for anything.

## Drive

1. Run `offline`. Stop on a failure.
2. Run `doctor`. Stop on a `FAIL`.
3. Pick the feature file in [features/](features/README.md) and hand the user its in-game steps as
   a numbered list. Say what they will need to do, and wait for them to say they are ready before
   they start. Ask them to tell you their Skinning skill as the bar shows it (for example
   `70/75`, plus any green bonus), and to press Print Screen at each marked step.
4. Pick up each screenshot and look at it:

```
.claude/skills/verify/verify.sh shot        # newest screenshot, at most 10 minutes old
.claude/skills/verify/verify.sh shot 30     # same, at most 30 minutes old
.claude/skills/verify/verify.sh shot <path> # an image the user pasted into the chat instead
```

The user may paste a desktop screenshot into the chat instead of pressing Print Screen. The message
then names the image's path; pass that path to `shot` so the proof is kept, since the pasted file
lives in a temporary folder.

It copies the screenshot to `.verify/` as a PNG and prints `image: <path>`. Open that path with the
Read tool. The readout is small; crop to the professions window when it is hard to read:
`magick <image> -crop 50%x60%+0+0 +repage <image>-crop.png`, adjusting the box to where the
window is.

5. Work out the expected level yourself from the skill the user reported
   (`lua5.1 -e 'local ns={} loadfile("Formula.lua")("SkinningCap", ns) print(ns.MaxSkinLevel(75))'`)
   and compare it with the text in the screenshot.

Stable handles:

- On screen: the text `Max Lv <n>` at the right end of the Skinning bar; the tooltip title
  `Max skinnable mob level` with the lines `Skill 1-99`, `Skill 100+` and `Your skill <n>`.
- In code: skill line id `393`; the bars are `StatusBar` on
  `ProfessionsFrame.BookPage.ProfessionsContentFrame.PrimaryProfession1` and `PrimaryProfession2`;
  the events are `ADDON_LOADED` and `SKILL_LINES_CHANGED`.
- There is no slash command. `/reload` is the only thing the user types.

## Evidence

Every helper run keeps its full output in `.verify/<date>-<time>-<command>-<pid>.txt` and prints
the path. Screenshots land in `.verify/<date>-<time>-<name>.png`. A proof of an in-game feature
needs all of:

- the `offline` output,
- the `doctor` output showing the installed code is this checkout,
- the screenshot showing the professions window with the readout (the resulting state),
- the skill number the user reported, and the level you computed from it,
- for the tooltip, a screenshot taken while hovering,
- for a live update, one screenshot before and one after the skill changed.

Proof standards:

- The screenshot wins. When the fake client passes and the screenshot shows something else, the
  feature is broken.
- Look at what `shot` picked up before trusting it. The newest file in the game's folder can be
  an unrelated screenshot with the professions window closed; that proves nothing.
- Check the screenshot's time, which `shot` prints. It must be later than the user's `/reload` or
  the moment you asked. An older file is a different session.
- Compute the expected level independently. A readout that merely exists proves nothing about the
  number.
- After a code change, a screenshot counts only if `doctor` showed the installed files identical
  to the checkout, and the user reloaded after that.
- State which half was not run. If the user did no in-game steps, say only the offline half ran.
- The smoke test's frames are fakes that copy the shape the addon expects. It cannot notice that
  the real professions window changed.

## Cleanup

The helper starts no processes and writes only under `.verify/`, which is git-ignored. Keep that
folder; it is the evidence. The originals of the screenshots stay in the game's `Screenshots`
folder; leave them for the user to delete.

## Helpers

- `verify.sh offline | doctor | shot [minutes | image path]`, executable. With no argument it prints its usage.
- `smoke.lua`, run by `verify.sh offline`, or alone from the addon root:
  `lua5.1 .claude/skills/verify/smoke.lua`. It defines a fake `CreateFrame`, `C_SkillInfo`,
  `C_Timer`, `GameTooltip` and `ProfessionsFrame`, loads the addon in `.toc` order, and plays a
  session: window opened, skill-ups, hover, Skinning dropped.
- `SKINNINGCAP_GAME_DIR` overrides the game folder (default is the Battle.net `_forever_` install
  under `~/Games/battlenet`).
- Needs `lua5.1`, `luajit` and `magick`.

## Limits

- One game, one session, and it belongs to the user. Two instances cannot run side by side.
- Nothing the addon does reaches a file. Without a screenshot there is no in-game evidence.
- A skill-up needs a mob to skin; the user decides whether that is worth doing for a proof.
