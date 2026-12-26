#!/usr/bin/env bash
# Skinning Cap verification helper. Read-only outside .verify/, where it keeps its output.
#   verify.sh offline          syntax check, formula tests, the addon run against a fake client, and the release zip's contents
#   verify.sh doctor           does the game load this code, and is it worth driving?
#   verify.sh shot [minutes]   copy the newest in-game screenshot (default: at most 10 minutes old) into .verify/
#   verify.sh shot <image>     copy an image the user pasted into the chat into .verify/
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
GAME="${SKINNINGCAP_GAME_DIR:-$HOME/Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_}"
EVIDENCE="$ROOT/.verify"

game_running() { pgrep -af 'Wow\.exe' | grep -qi '[\\/]_forever_[\\/]Wow\.exe'; }

toc_files() { grep -v '^#' "$ROOT/SkinningCap.toc" | tr -d '\r' | sed 's#\\#/#g' | grep -v '^$'; }

# the release zip is these files and nothing else; the toc and the files it loads are added to them
SHIP_EXTRA="CHANGELOG.md LICENSE icon.tga"

wanted() { echo SkinningCap.toc; toc_files; tr ' ' '\n' <<<"$SHIP_EXTRA"; }

# what the packager would zip: every file git would commit, minus dot paths (the packager skips
# those itself) and minus the ignore list in .pkgmeta
shipped() {
    local file entry skip
    git -C "$ROOT" ls-files --cached --others --exclude-standard | grep -Ev '(^|/)\.' | while read -r file; do
        [[ -f "$ROOT/$file" ]] || continue
        skip=0
        while read -r entry; do
            [[ "$file" == "$entry" || "$file" == "$entry"/* ]] && skip=1
        done < <(awk '/^ignore:/ {on = 1; next} /^[^ ]/ {on = 0} on && /^ *- / {sub(/^ *- */, ""); print}' "$ROOT/.pkgmeta" | tr -d '\r')
        [[ $skip == 1 ]] || echo "$file"
    done
}

release() {
    local failed=0 file tag top changed
    while read -r file; do
        echo "FAIL  $file would ship to players in the release zip: list it under ignore: in .pkgmeta, or add it to SHIP_EXTRA in verify.sh if players need it"; failed=1
    done < <(LC_ALL=C comm -23 <(shipped | LC_ALL=C sort) <(wanted | LC_ALL=C sort))
    while read -r file; do
        echo "FAIL  the release zip needs $file and would not contain it: create it, and keep it out of .gitignore and the ignore: list in .pkgmeta"; failed=1
    done < <(LC_ALL=C comm -13 <(shipped | LC_ALL=C sort) <(wanted | LC_ALL=C sort))
    tag="$(git -C "$ROOT" describe --tags --abbrev=0 --match 'v*' 2>/dev/null)"
    if [[ -z "$tag" ]]; then
        echo "note  no release tag is reachable from here, so the changelog was not checked"
        return $failed
    fi
    top="$(sed -n 's/^## *//p' "$ROOT/CHANGELOG.md" 2>/dev/null | head -1 | tr -d '\r')"
    changed="$(wanted | while read -r file; do
        git -C "$ROOT" diff --quiet "$tag" -- "$file" 2>/dev/null && git -C "$ROOT" cat-file -e "$tag:$file" 2>/dev/null || echo "$file"
    done | tr '\n' ' ')"
    if [[ -n "$changed" ]] && { [[ -z "$top" ]] || git -C "$ROOT" rev-parse -q --verify "refs/tags/v$top" >/dev/null; }; then
        echo "FAIL  files players get changed since $tag (${changed% }) and the top entry of CHANGELOG.md is ${top:-missing}: add a '## <next version>' entry above it saying what changed for players"; failed=1
    fi
    return $failed
}

offline() {
    local failed=0
    cd "$ROOT" || return 1
    while read -r file; do
        luajit -bl "$file" >/dev/null || { echo "syntax error in $file"; failed=1; }
    done < <(toc_files)
    echo "== lua5.1 tests/formula_test.lua"
    lua5.1 tests/formula_test.lua || failed=1
    echo "== lua5.1 .claude/skills/verify/smoke.lua"
    lua5.1 "$HERE/smoke.lua" || failed=1
    echo "== release zip contents and changelog"
    release || failed=1
    return $failed
}

doctor() {
    local failed=0 installed="$GAME/Interface/AddOns/SkinningCap" file want have
    if [[ "$(readlink -f "$installed" 2>/dev/null)" == "$ROOT" ]]; then
        echo "ok    the game loads this checkout through a symlink ($installed)"
    elif [[ -d "$installed" ]]; then
        echo "note  $installed is a copy, not a symlink: an edit here is not live until it is copied over"
        while read -r file; do
            if cmp -s "$ROOT/$file" "$installed/$file"; then
                echo "ok    installed $file is identical to this checkout"
            else
                echo "FAIL  installed $file differs from this checkout: the game runs other code"; failed=1
            fi
        done < <(toc_files)
        echo "      installed $(grep -i '^## Version' "$installed/SkinningCap.toc" | tr -d '\r')"
    else
        echo "FAIL  the addon is not installed at $installed"; failed=1
    fi
    while read -r file; do
        [[ -f "$ROOT/$file" ]] || { echo "FAIL  SkinningCap.toc lists $file, which does not exist"; failed=1; }
    done < <(toc_files)
    want="$(grep -i '^## Interface' "$ROOT/SkinningCap.toc" | tr -d '\r' | sed 's/.*: *//')"
    # .build.info sits one level above the client folder; the _forever_ client is product "wowf"
    have="$(awk -F'|' '$NF == "wowf" { split($(NF-2), v, "."); print v[1] * 10000 + v[2] * 100 + v[3] }' "$GAME/../.build.info" 2>/dev/null)"
    if [[ -n "$have" && "$want" == "$have" ]]; then
        echo "ok    Interface $want matches the installed client"
    else
        echo "FAIL  the toc says Interface $want, the installed client is ${have:-unknown}: the game lists the addon as out of date"; failed=1
    fi
    if game_running; then
        echo "ok    the game is running (the user's session: do not start, stop or type into it)"
    else
        echo "note  the game is closed: only the offline half can run until the user starts it"
    fi
    if [[ -d "$GAME/Screenshots" ]]; then
        echo "      newest screenshot: $(ls -t "$GAME/Screenshots" | head -1) $(stat -c %y "$GAME/Screenshots/$(ls -t "$GAME/Screenshots" | head -1)" 2>/dev/null | cut -c1-19)"
    else
        echo "      no Screenshots folder yet: the game makes it on the first Print Screen"
    fi
    return $failed
}

shot() {
    local minutes="${1:-10}" newest name out
    if [[ -f "$minutes" ]]; then
        newest="$minutes"
    else
    newest="$(find "$GAME/Screenshots" -maxdepth 1 -type f -mmin "-$minutes" -printf '%T@ %p\n' 2>/dev/null | sort -n | tail -1 | cut -d' ' -f2-)"
    if [[ -z "$newest" ]]; then
        echo "FAIL  no screenshot from the last $minutes minutes in $GAME/Screenshots"
        return 1
    fi
    fi
    name="$(basename "$newest")"
    out="$EVIDENCE/$(date +%Y%m%d-%H%M%S)-${name%.*}.png"
    # the game writes jpg, tga or png depending on the screenshotFormat setting; keep one readable format
    magick "$newest" "$out" || return 1
    echo "ok    screenshot $name taken $(stat -c %y "$newest" | cut -c1-19)"
    echo "image: $out"
}

command="${1:-}"
shift || true
case "$command" in
    offline | doctor | shot) ;;
    *) sed -n '2,6p' "${BASH_SOURCE[0]}"; exit 2 ;;
esac
mkdir -p "$EVIDENCE"
out="$EVIDENCE/$(date +%Y%m%d-%H%M%S)-$command-$$.txt"
{
    echo "\$ verify.sh $command $*"
    "$command" "$@"
    status=$?
    echo "exit $status"
    exit $status
} 2>&1 | tee "$out"
status=${PIPESTATUS[0]}
echo "kept: $out"
exit "$status"
