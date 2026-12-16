---
name: pane-colors
description: 'Recolor the terminal pane this session is displayed in, or restore its usual colors. Use when the user asks to make, turn, theme or color "this pane", "this tab", "this terminal" or "this window": a named palette (Dracula, Nord, Gruvbox, Catppuccin, Tokyo Night, Solarized and hundreds more), one of their own saved looks, a custom mix of background, text and accent colors, or a reset to the normal colors. Also use when they ask for the pane-colors example, sample or demo: a message showing every kind of text, to compare looks by. Also use when they ask which look or colors this pane has now, or say "pane-colors info". Also use when they want a look kept as a favorite, their favorites listed, or a random look ("surprise me"). A message that is only a pane-colors command ("pane-colors info", "pane-colors example", "pane-colors reset") is a request to run it in this pane, never a question about the pane-colors project.'
allowed-tools: Bash(pane-colors *)
compatibility: 'macOS with the Ghostty terminal (1.4 or later). Needs the pane-colors command on PATH; it is part of the same project as this skill.'
---

# Pane colors

`pane-colors` changes the colors of the Ghostty pane that shows this session. It finds the pane from the process that calls it, so run it yourself in this session; it needs no pane name or terminal path.

| The user asks for | Run |
| --- | --- |
| A palette or look by name: "make this pane Dracula" | `pane-colors apply dracula` |
| A palette with changes: "Nord, darker background, orange cursor" | `pane-colors apply nord --bg '#1b2130' --cursor '#ff9e64'` |
| One thing changed, the rest kept: "make the text a bit warmer" | `pane-colors set --fg '#f2e6d0'` |
| One of Claude Code's own colors changed: "make the accent pink" | `pane-colors set --role claude='#ff79c6'` |
| A color scheme with no name: "something dark purple" | `pane-colors themes purple` to look for one, otherwise `pane-colors set --bg … --fg …` |
| Their usual colors back | `pane-colors reset` |
| What exists | `pane-colors themes <word>` (search), `pane-colors show <name>` (its colors) |
| What this pane is wearing: "which look is this?", "what did I change?" | `pane-colors info` |
| A look kept as a favorite: "save this one", "add Carbonfox to my favorites" | `pane-colors favorite` for the look the pane has on, `pane-colors favorite carbonfox` for a named one |
| A favorite for one agent only: "favorite this just for Codex", "only in Claude" | `pane-colors favorite [name] --codex` or `--claude`. Without the user saying so, leave the option out: the favorite then counts everywhere |
| A favorite taken off, or their favorites listed | `pane-colors unfavorite [name]` (with `--codex` or `--claude`: off for that agent only), `pane-colors favorites` |
| A look they do not choose: "surprise me", "something different", "one of my favorites" | `pane-colors random`, or `pane-colors random --favorites` to pick among their favorites only |

`apply` replaces the whole look: background, text, cursor and the 16 ANSI colors. Use it whenever a palette is named, with options for the parts the user wants different. `set` changes only what its options name.

## Names

Any theme that ships with Ghostty works (about 800), plus the user's own presets. Spacing, case and punctuation do not matter. Common short names go to the usual variant: `gruvbox`, `catppuccin`, `solarized dark`, `solarized light`, `one dark`, `monokai`, `everforest`, `kanagawa`.

About fifty popular themes are applied in a tuned version, with lightness adjusted so Claude Code's text stays readable; the result line says "(tuned)". Add `--original` only if the user asks for the theme exactly as published. `pane-colors list` shows the tuned set, which is the best place to pick from when the user leaves the choice to you. The user's favorites come first in it, marked with a ★: prefer those.

If a name matches several looks, the command lists them and changes nothing. Pick the one the user most plausibly meant when it is clear (they said "light", or named the variant); otherwise ask.

## What can be tuned

Options for `apply` (on top of the named look) and `set` (on top of whatever is there now):

| Option | Changes |
| --- | --- |
| `--bg '#RRGGBB'` | Pane background |
| `--fg '#RRGGBB'` | Default text color: most of what you and the user type and read |
| `--cursor '#RRGGBB'` | Cursor |
| `--ansi N='#RRGGBB'` | One palette slot; repeat for more. 0-7 are black, red, green, yellow, blue, magenta, cyan, white; 8-15 their bright versions; 16-255 the extended colors |

Which slots show up in an agent's own interface:

- **Codex:** accents use slots 1, 2, 3, 5 and 6; shaded panels are mixed from the background and text colors.
- **Claude Code with the Pane colors theme** (`/theme`, "Pane colors"): every interface color follows the look. `apply` derives them from the look; to change one, add `--role TOKEN='#RRGGBB'` to `apply` or `set`. The ones people ask about: `claude` (accent and spinner), `inactive` (gray text), `userMessageBackground` (the block behind their prompts), `promptBorder`, `subtle` (dividers), `success`, `error`, `warning`, `suggestion`, `diffAdded`, `diffRemoved`. `pane-colors roles` lists all of them.
- **Claude Code with an ANSI theme** (`/theme`, "ANSI colors only"): secondary text is slot 7, the accent is slot 9, success 10, warnings 11, links and prompts 12, diff backgrounds 0 and 8.
- **Claude Code with its default theme:** only the background, default text and cursor apply; its accents and gray text are fixed colors that no terminal palette can change. Say so if the user asks why some text did not change. In the default theme a light look reads badly unless Claude Code's theme is `auto` or `light` (`/theme`); mention that when applying one, unless the session uses the Pane colors theme, where light looks work as they are.

Selection, bold and cursor-text colors cannot be changed per pane.

When choosing colors yourself, keep text readable: light text on a dark background or the reverse, and accents that stand out from both.

The result line says `(tuned)` when the look is one the user signed off by eye, and `(house style)` when it is a Ghostty theme with the default adjustments (brighter body text on dark looks). `--original` applies the theme untouched; use it only when they ask for the theme exactly as published.

## Saying what the pane is wearing

When the user asks which look this is, what they changed on it, or says "pane-colors info": run `pane-colors info` and reply with what it printed as a short list in the same order (pane, agent, look, what was changed, colors, the line about the agent's theme, and the commands on its last line). That list is the whole answer. Read nothing else first, and say nothing about the pane-colors project, its files or its state: the user is asking about their pane.

## Showing a sample

When the user asks for an example, a sample or a demo of the colors, or wants something on screen to judge looks by ("show me the pane-colors example", "show a sample so I can compare looks"): run `pane-colors example` and do the three steps it prints, exactly and in order. It has you write a small scratch file in the temp folder, edit it so a diff appears, and then send one fixed Markdown message holding every kind of text you draw: headings, bold, italic, inline code, a link, a quote, lists, a table and code blocks. Add nothing of your own; the last line of that message already tells the user what to do next.

The colors of a pane apply to text already on screen, so after this each look they ask for recolors the sample in place. Keep later replies to one line so the sample stays in view.

## Tuning looks at the keyboard

`pane-colors tune` is the user's own tool, not yours: it needs the keyboard, so you cannot run it. When they want to go through looks and choose colors by eye, tell them to run `pane-colors tune` in a plain terminal pane (not inside an agent session). It shows a Claude Code screen in each look and lets the arrow keys step the prompt block, gray text, input border, accent, diffs, background and text through colors; `a` approves, `x` rejects.

`pane-colors tune --codex` is the same for Codex: it saves a separate Codex version of a look, which `pane-colors apply` uses by itself in a pane running Codex (the result line then says `(tuned for Codex)`). In Codex only the background, text color and six ANSI slots can be tuned; its input box and secondary text follow the first two.

## Reviewing looks with the user

The user signs looks off one at a time in this pane. When they say "review looks", "next look", "approve", "reject", or ask for a change during a review:

| They say | Run |
| --- | --- |
| "review looks", "next" | `pane-colors review next` puts on the next look nobody has judged and prints its colors |
| "make the accent the pink", "prompt block darker", "gray text brighter" | `pane-colors set --role claude='#…'` (or `--bg`, `--fg`, `--ansi N=…`), choosing the color from the look's own colors printed by `review next` or `pane-colors review` |
| "approve", "good", "keep it" | `pane-colors review approve` saves exactly what the pane shows now, changes included |
| "reject", "no", with or without a reason | `pane-colors review reject <their reason>` |
| "where are we" | `pane-colors review` |

After `approve` or `reject`, run `pane-colors review next` straight away unless they asked to stop. Keep your replies to one line during a review: name the look now showing and what you changed. Prefer the look's own colors for changes (its blue, magenta, cyan, or a mix) over inventing new ones, and change one thing at a time so the user can judge it.

## Running it

Run the command by itself, exactly in the forms above: no `cd`, pipes, redirections, variables or other commands on the same line, and no absolute path. Combined with anything else it loses the permission it needs to reach the pane. Run it once and report its one-line result. If it fails, give the user the error text as printed; do not try to find or write to a terminal device yourself.

`pane-colors preview` prints a color test card, which only shows colors when the user runs it at their own shell prompt; suggest it, do not run it.

## If the command is missing

If running `pane-colors` fails with "command not found", the skill was installed without the command. Tell the user so and give them these lines to run themselves; do not clone or install anything unless they ask you to:

```
git clone https://github.com/sudoLuko/pane-colors ~/.pane-colors
~/.pane-colors/install.sh
```

Do not fall back to writing color escape sequences yourself.
