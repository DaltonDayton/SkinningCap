# Skinning Cap

A World of Warcraft addon for the `_forever_` client. After any change, run the `verify` skill.

## Rules and what enforces them

When the operator corrects you, fix the mistake and add a row. A rule that nothing enforces and
gets broken again moves up: architecture, then a check, then a test. Drop a row once its mistake
cannot happen.

| Rule | Enforced by |
| --- | --- |
| The addon version is the release tag, never typed in. | `@project-version@` in `SkinningCap.toc`; the packager fills it in. |
| Only the files players need go in the release zip. | `verify.sh offline` fails on any other file and names `.pkgmeta` `ignore:` or `SHIP_EXTRA` as the fix. |
| Every file the `.toc` loads is in the release zip. | `verify.sh offline`. |
| A change to a file players get comes with a new top entry in `CHANGELOG.md`. | `verify.sh offline` compares against the last `v*` tag. |
| Checks run one way: `.claude/skills/verify/verify.sh offline`. | `.github/workflows/verify.yml` runs that command on every push and pull request. |
| Commit straight to `main`; do not make a branch unless asked. | Nothing. The operator's preference (2026-12-26). |
| The readout is reported as working in the game only from a screenshot. | Nothing. Judgment call; the `verify` skill says how. |
