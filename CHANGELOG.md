# Changelog

## 0.2.0 (2026-12-16)

- Favorites: `pane-colors favorite <look>` keeps a look as a favorite, and with no name it keeps the one the pane has on. `pane-colors unfavorite` takes one off and `pane-colors favorites` lists them.
- A favorite counts in every pane unless it is kept for one agent: `pane-colors favorite <look> --codex` or `--claude`. A look can suit one agent and not the other. A pane running Codex then shows and picks from the favorites kept everywhere plus Codex's own, and the same for Claude Code.
- `pane-colors list` and `pane-colors themes` put favorites first, marked with a ★. `pane-colors info` marks the look when it is one.
- `pane-colors random` applies a look picked at random from what `list` shows; `--favorites` picks among your favorites only. The look already on is not picked again when there is another.
- Favorites are kept in `~/.config/pane-colors/favorites.json`, outside the install.

## 0.1.1 (2026-12-12)

- Fixed: `npx skills add` and other installers with a strict YAML parser found no skill, because the skill's description was not quoted. Claude Code and Codex were not affected.
- README: the looks page is linked near the top; it says plainly that most themes are not hand-tuned; new sections on what the tool runs and touches, and on support.
- A privacy statement at `docs/privacy.md`: nothing is collected or sent.

## 0.1.0 (2026-12-12)

First version.

- `pane-colors apply`, `set` and `reset`: recolor the Ghostty pane a Claude Code or Codex session runs in, from chat or by hand. The pane is found from the calling process, never from window focus.
- Any theme that ships with Ghostty by name, with overrides for background, text, cursor and palette slots.
- **Pane colors**, a Claude Code theme that makes Claude's own interface colors part of the look.
- 39 popular dark looks tuned by hand for Claude Code; default rules for every other theme.
- `pane-colors tune`: change any look live in the pane with the arrow keys and save it. `--codex` tunes a separate version of a look for Codex.
- `pane-colors example`: the agent prints every kind of text it draws, so looks can be compared in place.
- `pane-colors info`: which look a pane is wearing, what was changed on top of it, and what follows it.
- `docs/index.html`: every look as Claude Code and Codex draw it.

Known limits: macOS and Ghostty only; no hand-tuned light looks; in Codex the input box and diff fills cannot be tuned separately.
