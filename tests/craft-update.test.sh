#!/usr/bin/env bash
# Runs rootfs/usr/local/bin/craft-update against a fake release tree served
# through file:// URLs. Usage: bash tests/craft-update.test.sh
set -u

here=$(cd "$(dirname "$0")" && pwd)
updater="$here/../rootfs/usr/local/bin/craft-update"
arch=$(uname -m)
failures=0

check() {
    if eval "$2"; then
        echo "ok   $1"
    else
        echo "FAIL $1"
        sed 's/^/     /' "$w/log"
        failures=$((failures + 1))
    fi
}

# Publishes version $2 of the app in release tree $1 and marks it latest.
publish() {
    local tree=$1 version=$2 name="demo-$2-linux-$arch"
    mkdir -p "$tree/stage/$name/bin" "$tree/download/v$version"
    printf '#!/bin/sh\necho %s\n' "$version" > "$tree/stage/$name/bin/demo"
    chmod +x "$tree/stage/$name/bin/demo"
    tar czf "$tree/download/v$version/$name.tar.gz" --owner=1001 --group=1001 -C "$tree/stage" "$name"
    (cd "$tree/download/v$version" && sha256sum "$name.tar.gz" > SHA256SUMS.txt)
    printf '{\n  "tag_name": "v%s",\n  "prerelease": false\n}\n' "$version" > "$tree/latest.json"
}

# Runs the updater for an image that ships version $2, with $1 as /config.
run() {
    local work=$1 image=$2
    shift 2
    env CRAFT_APP=demo CRAFT_TITLE=Demo CRAFT_VERSION="$image" \
        CRAFT_HOME="$work/config/craft" \
        CRAFT_RELEASES="file://$work/tree/latest.json" \
        CRAFT_DOWNLOADS="file://$work/tree/download" \
        "$@" bash "$updater" > "$work/log" 2>&1
}

current() { readlink "$1/config/craft/current" 2>/dev/null; }

fresh() {
    local work
    work=$(mktemp -d)
    mkdir -p "$work/tree" "$work/config"
    echo "$work"
}

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0
check "a newer release is installed and becomes current" '[ "$(current "$w")" = 0.22.0 ] && [ "$("$w/config/craft/current/bin/demo")" = 0.22.0 ]'

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0
check "the installed files belong to the updater, not to the archive's owner" '[ "$(stat -c %u "$w/config/craft/0.22.0/bin/demo")" = "$(id -u)" ]'

w=$(fresh); publish "$w/tree" 0.21.0; run "$w" 0.21.0
check "the release the image ships installs nothing" '[ -z "$(current "$w")" ] && [ ! -d "$w/config/craft/0.21.0" ]'

w=$(fresh); publish "$w/tree" 0.22.0; echo "0000  demo-0.22.0-linux-$arch.tar.gz" > "$w/tree/download/v0.22.0/SHA256SUMS.txt"; run "$w" 0.21.0
check "a download with the wrong checksum is discarded" '[ -z "$(current "$w")" ] && [ ! -d "$w/config/craft/0.22.0" ]'

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0; run "$w" 0.21.0 AUTO_UPDATE=false
check "switching updates off falls back to the image's version" '[ -z "$(current "$w")" ]'

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0; rm "$w/tree/latest.json"; run "$w" 0.23.0
check "an image newer than the download takes over" '[ -z "$(current "$w")" ]'

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0; rm "$w/tree/latest.json"
run "$w" 0.21.0
# shellcheck disable=SC2034 # read by the eval in check
status=$?
check "an unreachable release list keeps the installed version" '[ $status -eq 0 ] && [ "$(current "$w")" = 0.22.0 ]'

w=$(fresh)
for v in 0.22.0 0.23.0 0.24.0; do publish "$w/tree" "$v"; run "$w" 0.21.0; done
check "only the current and the previous version are kept" '[ "$(current "$w")" = 0.24.0 ] && [ -d "$w/config/craft/0.23.0" ] && [ ! -d "$w/config/craft/0.22.0" ]'

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0
cp "$(command -v bash)" "$w/config/craft/0.22.0/bin/demo"
"$w/config/craft/0.22.0/bin/demo" -c "sleep 60; :" & app=$!
for v in 0.23.0 0.24.0; do publish "$w/tree" "$v"; run "$w" 0.21.0; done
check "the version the app still runs is kept" '[ -d "$w/config/craft/0.22.0" ]'
kill "$app"

w=$(fresh); publish "$w/tree" 0.22.0; run "$w" 0.21.0; publish "$w/tree" 0.22.0; run "$w" 0.21.0
check "a second run with nothing new keeps the installed version" '[ "$(current "$w")" = 0.22.0 ] && grep -q "is up to date" "$w/log"'

[ "$failures" -eq 0 ] && echo "all passed" || { echo "$failures failed"; exit 1; }
