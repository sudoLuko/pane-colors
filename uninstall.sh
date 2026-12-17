#!/bin/zsh
# Undo install.sh. Removes only what points at this folder or was written by the installer.
set -eu
here=${0:A:h}

unlink_if_ours() {   # a link is removed only if it leads into this folder
  if [[ -L $1 && "$(readlink "$1")" == "$here"* ]]; then
    rm "$1"; echo "removed  $1"
  elif [[ -e $1 || -L $1 ]]; then
    echo "kept     $1 (not a link into $here)"
  fi
}
unlink_if_ours ~/.local/bin/pane-colors
unlink_if_ours ~/.claude/skills/pane-colors
unlink_if_ours ~/.codex/skills/pane-colors

for file in ~/.claude/themes/pane.json ~/.codex/rules/pane-colors.rules; do
  if [[ -f $file ]]; then rm "$file"; echo "removed  $file"; fi
done

if grep -q '"theme" *: *"custom:pane"' ~/.claude/settings.json 2>/dev/null; then
  echo "note     Claude Code is still set to the Pane colors theme: pick another with /theme."
fi
if grep -q '^terminal_title *=.*thread-id' ~/.codex/config.toml 2>/dev/null; then
  echo "note     ~/.codex/config.toml still has thread-id in terminal_title. It is harmless; remove it there if you like."
fi
echo "note     your own presets, tuned looks and favorites (~/.config/pane-colors) and the log (~/.local/state/pane-colors) were left alone."
echo "note     a pane that is still recolored keeps its colors until it is closed."
