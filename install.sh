#!/bin/zsh
# One-time setup for pane-colors. Safe to run again.
set -eu
here=${0:A:h}

mkdir -p ~/.local/bin ~/.claude/skills
ln -sfn "$here/bin/pane-colors" ~/.local/bin/pane-colors
ln -sfn "$here/skills/pane-colors" ~/.claude/skills/pane-colors
# A copy, not a link: Claude Code watches this folder and reloads themes when a file changes.
mkdir -p ~/.claude/themes
cp "$here/themes/pane.json" ~/.claude/themes/pane.json
echo "command:      ~/.local/bin/pane-colors"
echo "claude skill: ~/.claude/skills/pane-colors"
echo "claude theme: ~/.claude/themes/pane.json  (pick \"Pane colors\" in /theme to use it)"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "note:         ~/.local/bin is not on your PATH; add it so agents can find pane-colors" ;;
esac
[[ -d /Applications/Ghostty.app ]] || echo "note:         Ghostty was not found in /Applications; theme names come from its bundled themes"

if [[ -d ~/.codex ]]; then
  mkdir -p ~/.codex/skills ~/.codex/rules
  ln -sfn "$here/skills/pane-colors" ~/.codex/skills/pane-colors
  # A regular file: Codex skips symlinked .rules files.
  cat > ~/.codex/rules/pane-colors.rules <<EOF
# pane-colors recolors the Ghostty pane showing the session ($here).
# It has to run outside the command sandbox to reach the pane's terminal device
# and to ask Ghostty for pane titles. host_executable pins the name to one file,
# so a same-named script elsewhere is not covered by the rule.
host_executable(name="pane-colors", paths=["$HOME/.local/bin/pane-colors"])
prefix_rule(pattern=["pane-colors"], decision="allow")
EOF
  echo "codex skill:  ~/.codex/skills/pane-colors"
  echo "codex rule:   ~/.codex/rules/pane-colors.rules"

  config=~/.codex/config.toml
  if grep -q '^terminal_title *=.*thread-id' "$config" 2>/dev/null; then
    echo "codex title:  thread-id already in tui.terminal_title"
  elif grep -q '^terminal_title *=' "$config" 2>/dev/null; then
    echo "codex title:  add \"thread-id\" to terminal_title in $config yourself (it is already customized)"
  elif grep -q '^\[tui\]$' "$config" 2>/dev/null; then
    cp -p "$config" "$config.before-pane-colors"
    /usr/bin/sed -i '' 's/^\[tui\]$/[tui]\
terminal_title = ["activity", "thread-name", "project-name", "thread-id"]/' "$config"
    echo "codex title:  added terminal_title to [tui] in $config (backup: $config.before-pane-colors)"
  else
    cp -p "$config" "$config.before-pane-colors" 2>/dev/null || true
    printf '\n[tui]\nterminal_title = ["activity", "thread-name", "project-name", "thread-id"]\n' >> "$config"
    echo "codex title:  added [tui] terminal_title to $config"
  fi
  echo "Restart codex in any pane that was already open."
fi
