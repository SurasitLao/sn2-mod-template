#!/usr/bin/env bash
# Deploy this mod into the live game folder and the Vortex staging folder.
# Run from Git Bash:  ./deploy.sh
#
# Set MOD_NAME to match the mod folder name (and main.lua's MOD_NAME).
set -e

MOD_NAME="ExampleMod"

REPO_MOD="$(cd "$(dirname "$0")/$MOD_NAME" && pwd)"
USER_NAME="${USERNAME:-$USER}"

GAME="/c/Program Files (x86)/Steam/steamapps/common/Subnautica2/Subnautica2/Binaries/Win64/ue4ss/Mods/$MOD_NAME"
VORTEX="/c/Users/$USER_NAME/AppData/Roaming/Vortex/subnautica2/mods/$MOD_NAME/$MOD_NAME"

for DST in "$GAME" "$VORTEX"; do
    PARENT="$(dirname "$DST")"
    if [ -d "$PARENT" ] || [ -d "$DST" ]; then
        mkdir -p "$DST/Scripts"
        cp -f "$REPO_MOD/Scripts/"*.lua "$DST/Scripts/"
        cp -f "$REPO_MOD/enabled.txt"   "$DST/enabled.txt"
        echo "deployed -> $DST"
    else
        echo "skip (parent not found) -> $DST"
    fi
done

echo "Done. Restart the game to load changes."
