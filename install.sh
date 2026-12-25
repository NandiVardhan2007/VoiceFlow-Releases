#!/bin/sh
# Installs the newest VoiceFlow on a Mac or on Linux:
#   curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/install.sh | sh
# Set VOICEFLOW_CHECK_ONLY=1 to download and verify without installing.
set -eu

stop() { printf '  %s\n' "$1" >&2; exit 1; }

main() {
    printf '\n  VoiceFlow\n'
    command -v curl >/dev/null || stop "This needs curl. Install it, then try again."
    machine=$(uname -m)
    case "$(uname -s)" in
        Darwin) case "$machine" in arm64) kind='mac-arm64\.dmg' ;; *) stop "VoiceFlow needs a Mac with an Apple chip (M1 or newer)." ;; esac ;;
        Linux) [ "$machine" = x86_64 ] || stop "VoiceFlow for Linux needs a 64-bit Intel or AMD computer."; kind='linux-x64\.AppImage' ;;
        *) stop "On Windows, use the PowerShell command from the project page." ;;
    esac
    work=$(mktemp -d)
    trap 'rm -rf "$work"' EXIT INT TERM
    curl -fsSL --retry 3 -H 'User-Agent: VoiceFlow' -o "$work/release.json" https://api.github.com/repos/NandiVardhan2007/VoiceFlow-Releases/releases/latest || stop "GitHub could not be reached. Check your connection and try again."
    # one line for each file: its digest, then its address
    tr -d '\n' <"$work/release.json" | sed 's/"url"/\n&/g' | sed -n 's/.*"digest": *"sha256:\([0-9a-f]*\)".*"browser_download_url": *"\([^"]*\)".*/\1 \2/p' >"$work/files"
    line=$(grep -E "/VoiceFlow-[0-9.]+-$kind\$" "$work/files" | head -n 1) || true
    [ -n "$line" ] || stop "The newest release has no download for this computer yet."
    digest=${line%% *} url=${line#* }
    printf '  Downloading %s\n' "${url##*/}"
    curl -fL --retry 3 --progress-bar -o "$work/app" "$url" || stop "The download stopped. Check your connection and try again."
    if command -v sha256sum >/dev/null; then got=$(sha256sum "$work/app"); else got=$(shasum -a 256 "$work/app"); fi
    [ "${got%% *}" = "$digest" ] || stop "The download was damaged. Please try again."
    [ -z "${VOICEFLOW_CHECK_ONLY:-}" ] || { printf '  Downloaded and verified. Nothing was installed.\n'; exit 0; }

    if [ "$(uname -s)" = Darwin ]; then
        folder=/Applications; [ -w "$folder" ] || { folder="$HOME/Applications"; mkdir -p "$folder"; }
        osascript -e 'quit app "VoiceFlow"' >/dev/null 2>&1 || true
        mkdir "$work/disk"
        hdiutil attach -nobrowse -quiet -mountpoint "$work/disk" "$work/app" || stop "The disk image did not open."
        rm -rf "$folder/VoiceFlow.app.new"
        cp -R "$work/disk/VoiceFlow.app" "$folder/VoiceFlow.app.new"
        hdiutil detach -quiet "$work/disk" || true
        rm -rf "$folder/VoiceFlow.app"
        mv "$folder/VoiceFlow.app.new" "$folder/VoiceFlow.app"
        open "$folder/VoiceFlow.app"
    else
        folder="$HOME/.local/bin"; icons="$HOME/.local/share/icons/hicolor/256x256/apps"; menu="$HOME/.local/share/applications"
        mkdir -p "$folder" "$icons" "$menu"
        chmod +x "$work/app"
        mv -f "$work/app" "$folder/VoiceFlow.AppImage"
        curl -fsSL -o "$icons/voiceflow.png" https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/logo.png || true
        printf '[Desktop Entry]\nType=Application\nName=VoiceFlow\nComment=Private voice dictation\nExec="%s"\nIcon=voiceflow\nCategories=Utility;Accessibility;\n' "$folder/VoiceFlow.AppImage" >"$menu/voiceflow.desktop"
        command -v fusermount3 >/dev/null || command -v fusermount >/dev/null || printf '  If it does not open, install the package fuse3.\n'
        nohup "$folder/VoiceFlow.AppImage" >/dev/null 2>&1 &
    fi
    printf '  Done. VoiceFlow is opening.\n\n'
}

main "$@"
