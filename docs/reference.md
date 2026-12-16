# pane-colors reference

The details behind the [README](../README.md).

## Tuning a look

`pane-colors tune` goes through the shortlisted looks in a plain terminal pane. It redraws a captured Claude Code screen through the same palette slots Claude Code uses under the Pane colors theme, so the pane shows what a session would.

| Key | Does |
| --- | --- |
| ↑ ↓ | pick an element: prompt block, gray text, input border, accent, mascot, diffs, changed words, background, text |
| Tab | switch to the code colors (plain code, strings, keywords, comments and so on) and back |
| ← → | step that element through colors made from the look: neutral, then its own hues |
| - + | weaker or stronger |
| r | back to what the look derives |
| # | type a color of your own |
| space | show the look before your changes; any key returns |
| a, x | approve (saved exactly as shown, as the look's tuned preset) or reject with a reason |
| n, p, q | next look, previous look, quit |

Choices carry to the next look as a recipe ("blue at 14%"), so one that works can be approved down the list. Approved looks are saved under `~/.config/pane-colors/tuned/` and win over the shipped look of the same name, so an update never overwrites them; verdicts and recipes go to `~/.config/pane-colors/signoff.json`. `pane-colors tune Nord "Rose Pine"` goes through named looks, reopening a judged one with its saved choices; `--fresh` starts them over from the published theme and the default rules; `--mirror /dev/ttysNNN` recolors a second pane too, such as one with a live Claude Code session (its device is what `pane-colors where` prints there).

The same verdicts can be given from chat with `pane-colors review next`, `approve` and `reject`.

## Tuning a look for Codex

Codex has no theme to point at slots. It draws from the pane's background, its text color and ANSI slots 1 to 6, and mixes its input box, sent-prompt bar and secondary text from the first two with fixed arithmetic. Its accent blue, its warning color and its diff fills are its own. A syntax theme file can use the 16 ANSI slots, but Codex turns any higher slot into a fixed color, so there is no equivalent of the Pane colors theme.

What can be tuned is therefore the background, the text color and six slots, and a look can hold a second set of those for Codex only:

```
pane-colors tune --codex            # the shortlist, as Codex draws it
pane-colors tune --codex Nord       # named looks
```

Same keys as above. The sample is a captured Codex screen; the input box, sent prompt and secondary text are shown as rows that follow the background and text, computed with Codex's own formulas. Approving saves the colors as that look's Codex version (`"codex"` in its file under `~/.config/pane-colors/tuned/`). `--fresh` starts from the look without its Codex version.

`pane-colors apply` gives a pane running Codex the Codex version when the look has one, and says `(tuned for Codex)`; a pane running anything else gets the look as before. `--agent codex` or `--agent claude` picks one by hand. A look with no Codex version is applied to Codex unchanged. Set Codex's syntax theme to `ansi` (`/theme`) so code follows the slots.

## Names and your own presets

Names resolve against, in order: your presets in `~/.config/pane-colors/presets/`, looks you have tuned yourself (`~/.config/pane-colors/tuned/`), the hand-tuned looks that ship in `tuned/`, your Ghostty themes in `~/.config/ghostty/themes/`, and the roughly 800 themes inside the Ghostty app. Case, spacing and punctuation are ignored. A few common names map to the usual variant (`gruvbox` to Gruvbox Dark, `catppuccin` to Catppuccin Mocha, `solarized dark` to iTerm2 Solarized Dark, `one dark` to Atom One Dark). A name that matches several looks lists them and changes nothing.

A preset is a JSON file. Everything is optional:

```json
{
  "label": "Dracula Builder",
  "base": "Dracula",
  "background": "#2b1d14",
  "foreground": "#ffe8d2",
  "cursor": "#ffaa56",
  "ansi": { "9": "#ff9e64", "12": "#8be9fd" }
}
```

`base` is any other look; the rest overrides it. `ansi` is either a list of 16 colors or slot-to-color pairs; `palette` takes pairs for slots up to 255.

## Favorites and random looks

`pane-colors favorite <name>` keeps a look as a favorite; any look can be one, tuned or not. With no name it keeps the look the pane has on, which is the look as it comes, without colors changed on top with `set`. `pane-colors unfavorite [name]` takes one off and `pane-colors favorites` lists them.

Favorites come first in `pane-colors list` and `pane-colors themes`, marked with a ★ (an asterisk where the output cannot carry a star), and `pane-colors info` marks the look when it is one.

A favorite counts everywhere unless you keep it for one agent, since a look can suit Claude Code and not Codex, or the reverse:

| Command | Result |
| --- | --- |
| `pane-colors favorite nord` | A favorite everywhere |
| `pane-colors favorite nord --codex` | A favorite in Codex only (`--claude` for Claude Code only) |
| `pane-colors unfavorite nord` | No longer a favorite anywhere |
| `pane-colors unfavorite nord --claude` | Off for Claude Code; a favorite everywhere becomes one in Codex only |

A pane running Codex stars and picks from the favorites kept everywhere plus Codex's own, and a pane running Claude Code the same with its own. At a plain shell prompt every favorite counts. `pane-colors favorites` always lists all of them, with `Codex only` or `Claude Code only` beside those kept for one agent, and stars the ones that count in the pane it was run in.

They are kept by name in `~/.config/pane-colors/favorites.json`, which you can edit: three lists named `everywhere`, `claude` and `codex`. A favorite whose look is gone, such as a preset you deleted, stays on file until you take it off.

`pane-colors random` applies a look picked at random from what `list` shows: your presets, the hand-tuned looks and your favorites. `--favorites` picks among the favorites that count in the pane. The look the pane already has on is not picked again when there is another to choose.

## What can and cannot be recolored

Ghostty accepts 259 colors per pane at runtime, and `pane-colors` can set all of them:

| Knob | Count | What draws with it |
| --- | --- | --- |
| Background | 1 | The pane, its padding, and (for a top split) the titlebar |
| Default text | 1 | Any text a program prints without asking for a color |
| Cursor | 1 | The cursor |
| ANSI colors, slots 0-15 | 16 | Text and backgrounds a program asks for by name (red, bright blue, ...) |
| Extended palette, slots 16-255 | 240 | The 6×6×6 color cube and 24 grays; they do not follow slots 0-15 |

Not settable per pane in Ghostty 1.4: selection colors, bold color and cursor-text color (config only). Text a program draws in direct RGB ignores every palette.

How much of each agent's own interface follows:

| Agent | Follows the pane |
| --- | --- |
| Codex | Nearly everything: body text, accents (slots 1, 2, 3, 5, 6), and its shaded panels, which it mixes from the background and text colors |
| Claude Code, Pane colors theme (the one this project adds) | Everything: each interface color has a palette slot of its own, filled from the look |
| Claude Code, ANSI theme (`/theme`, "ANSI colors only", or `"theme": "dark-ansi"` in settings) | Everything: secondary text is slot 7, the accent slot 9, success 10, warnings 11, links 12, diff backgrounds 0 and 8 |
| Claude Code, default theme | Background, body text and cursor only; its accents, gray text and diff colors are fixed RGB |

Both agents read the terminal's colors at startup and listen for color-scheme reports. Ghostty sends that report only for config changes, so after changing a pane `pane-colors` has Ghostty deliver one to the agent in it, and the agent re-reads the colors and redraws. This is why Codex's shaded panels update at once.

## Claude Code's own colors

In its default theme Claude Code draws its accent, gray text, prompt block, borders and diffs in fixed colors, so a look can only change the background, body text and cursor around them. This project adds a Claude Code theme, **Pane colors** (`themes/pane.json`), that instead points each of those colors at a spare slot of the terminal's 256-color palette. Pick it once in `/theme`. From then on `pane-colors apply` fills those slots for the look: grays and panels are mixes of the look's text and background, the accent is its red lifted toward the text color, status colors and diffs come from its own red, green, yellow and blue. Code highlighting uses the look's 16 ANSI slots.

- `pane-colors roles` lists the tokens and their slots.
- `--role TOKEN='#RRGGBB'` on `apply` or `set` overrides one, e.g. `pane-colors set --role claude='#ff79c6'`.
- A preset can fix them under `"claude": {"inactive": "#a9aaab", ...}`; the tuned presets do.
- In a pane with no look applied, the slots hold the terminal's stock colors, which were chosen to be close to Claude Code's own dark colors.
- The theme is based on Claude Code's ANSI theme and works for light looks too, since every color it draws comes from the look.

## Default rules for themes nobody has tuned

The numbers behind the derived colors come from the first sign-off pass: 39 popular dark themes adjusted and approved by eye with `pane-colors tune`. Nearly all of them ended in the same place, so that is now the default for every other theme:

| Element | Rule |
| --- | --- |
| Body text | 30% toward white (dark looks only) |
| Gray text | 82% of the way from background to text |
| Input border | 80% of the way from background to text |
| Prompt block | neutral, background mixed 10% toward the text color |
| Accent and mascot | the look's red, lifted 15% toward the text color |
| Diff fills | the look's green and red at 32% over the background |
| Changed words in a diff | the same green and red at 65% |

`pane-colors apply <theme>` says `(tuned)` for a signed-off look and `(house style)` for one that only has the rules. `--original` gives the theme as Ghostty ships it. No light look was in the pass, so light looks keep their own text color.

## How the pane is found

Colors are xterm OSC 10/11/12/4 sequences written to the pane's TTY device; resets are OSC 110/111/112/104, which return to whatever the Ghostty config says. Window focus is never consulted.

- **Claude Code, a plain shell, Codex without its daemon:** the first parent process that owns a terminal is the client in the pane.
- **Codex with its shared daemon (the default):** commands are children of the daemon, which serves every Codex pane, so there is no parent to follow. Instead each Codex client shows its thread id in its own pane title (`thread-id` in `tui.terminal_title`), the command gets the calling thread in `CODEX_THREAD_ID`, and Ghostty's AppleScript interface gives each pane's title, TTY and foreground process. The pane whose title carries the thread id and which is running `codex` is the target.

## What is installed where

`./install.sh` sets all of this up and can be run again safely.

| Piece | Location | Purpose |
| --- | --- | --- |
| Command | `~/.local/bin/pane-colors` → `bin/pane-colors` in the clone | On PATH for agents and for you |
| Claude Code skill | `~/.claude/skills/pane-colors` → `skills/pane-colors/` | Tells Claude when to run it; `allowed-tools` lets it run without a prompt |
| Claude Code theme | `~/.claude/themes/pane.json` (a copy of `themes/pane.json`) | The Pane colors theme: points each of Claude Code's interface colors at a palette slot |
| Codex skill | `~/.codex/skills/pane-colors` → `skills/pane-colors/` | Same instructions for Codex |
| Codex allow rule | `~/.codex/rules/pane-colors.rules` | Runs this one executable outside the command sandbox with no prompt. The sandbox otherwise blocks the terminal device and AppleScript |
| Codex title setting | `terminal_title` under `[tui]` in `~/.codex/config.toml` | Adds `thread-id` to the pane title (shown as the first 29 characters + `...`) |

Your own files are never inside the clone: presets in `~/.config/pane-colors/presets/`, looks you tuned in `~/.config/pane-colors/tuned/`, your favorites in `~/.config/pane-colors/favorites.json`, and a log of actions in `~/.local/state/pane-colors/`.

`./uninstall.sh` removes the links, the Claude Code theme file and the Codex rule. It leaves `terminal_title` in `~/.codex/config.toml` alone and tells you how to take it out, and it reminds you to pick another theme in Claude Code's `/theme` if Pane colors was selected.
