<h1 align="center">pane-colors</h1>

<p align="center">
  Give each terminal pane its own color theme, by asking the coding agent inside it.
</p>

<p align="center">
  <a href="https://github.com/sudoLuko/pane-colors/releases"><img alt="Release" src="https://img.shields.io/github/v/release/sudoLuko/pane-colors"></a>
  <a href="LICENSE"><img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-blue"></a>
  <img alt="macOS" src="https://img.shields.io/badge/macOS-Ghostty%201.4%2B-black">
  <img alt="Claude Code and Codex" src="https://img.shields.io/badge/agents-Claude%20Code%20%C2%B7%20Codex-orange">
</p>

<p align="center">
  <img src="docs/demo.gif" alt="A Claude Code pane changing from one look to the next" width="800">
</p>

<p align="center">
  <a href="https://sudoluko.github.io/pane-colors/"><b>Browse every look</b></a> ·
  <a href="#install">Install</a> ·
  <a href="#use">Use</a> ·
  <a href="#tune-a-look-yourself">Tune</a> ·
  <a href="docs/reference.md">Reference</a>
</p>

> **[See every look in your browser →](https://sudoluko.github.io/pane-colors/)**
> Each one is drawn the way Claude Code and Codex show it: the 39 hand-tuned looks first, then the rest of Ghostty's themes.

Start `claude` or `codex` in [Ghostty](https://ghostty.org) as usual and say "make this pane Dracula", or "Tokyo Night with a darker background and an orange cursor". The colors change in place while the agent keeps running. Say "restore my usual colors" to go back. One pane can be Dracula, the next Gruvbox, the next your own mix: a quick way to tell sessions apart.

- **39 looks tuned by hand** for Claude Code. Every other theme that ships with Ghostty (about 780 more) works too, with default rules instead of hand tuning.
- **Everything follows the look.** A small Claude Code theme makes Claude's own interface colors (prompt block, gray text, borders, accent, diffs) part of the look, not just the background.
- **You can tune any look yourself**, live in the pane, with the arrow keys.
- **Codex too**, with its own tuned version of a look when you want one.
- **Keep your favorites.** Star the looks you like, for one agent or both, and ask for a random one.
- **Small.** One Python file and a skill. Nothing to install beyond what macOS already has.

## Install

You need macOS, Ghostty 1.4 or later, and Claude Code or Codex (tested with Claude Code 2.1.349 and Codex 0.178.0). The command uses the Python 3 at `/usr/bin/python3` that comes with Apple's command line tools.

```
git clone https://github.com/sudoLuko/pane-colors.git ~/.pane-colors
~/.pane-colors/install.sh
```

Then, once:

1. **Claude Code:** run `/theme` and pick **Pane colors**. Without it a look only changes the background and body text, and Claude keeps its own fixed colors on top.
2. **Codex:** restart any Codex pane that was already open. If code should follow the look, pick the `ansi` syntax theme in Codex's `/theme`.
3. Make sure `~/.local/bin` is on your `PATH`.

The installer links into `~/.pane-colors`, so keep that folder; `git -C ~/.pane-colors pull` updates it. It can be run again safely, and the [reference](docs/reference.md#what-is-installed-where) lists every file it touches.

### Other ways to install

**As a Claude Code plugin.** One line, no script: the plugin carries the command, the skill and the theme.

```
/plugin install pane-colors --marketplace sudoLuko/pane-colors
```

The command is then available to Claude but not at your own shell prompt, and Codex is not set up, so use the clone above if you want `pane-colors tune` or Codex. Use one route or the other, not both.

**With a skill installer** such as `npx skills add sudoLuko/pane-colors`. This installs the skill only; the skill tells the agent how to get the command if it is missing.

**Plugin directories.** pane-colors is not listed in Anthropic's or OpenAI's plugin directories for now. Anthropic's accepts a plugin that ships a program only from verified organizations, and OpenAI's is built around plugins that do not depend on a local command. Install it from this repository with one of the routes above.

## Use

From a session, in plain words:

| You say | What happens |
| --- | --- |
| "Make this pane Dracula" | The look is applied to the pane the session is in |
| "Catppuccin, the light one" / "Nord but with a darker background" | Names are matched loosely; single colors can be overridden |
| "Make the accent pink" / "prompt block darker" | One element changes, the rest stays |
| "Show me the pane-colors example" | The agent prints one message with every kind of text, so you can compare looks in place |
| "Which look is this?" | The look the pane is wearing and what you changed on it |
| "Add this one to my favorites" / "surprise me with one of my favorites" | The look is kept as a favorite; a random one of them is applied |
| "Restore my usual colors" | Back to the colors in your Ghostty config |

Or by hand at any shell prompt: `pane-colors apply nord`, `pane-colors reset`.

Colors belong to the pane, not the session: they stay until you reset them or close the pane, and no other pane is affected.

## The looks

[The looks page](https://sudoluko.github.io/pane-colors/) shows each one as Claude Code and Codex draw it. `pane-colors list` shows the hand-tuned looks and `pane-colors themes [words]` searches all of them. Looks you mark with `pane-colors favorite` come first in both, with a ★.

| Batch | Looks | What you get |
| --- | --- | --- |
| Hand-tuned | 39 popular dark themes (Dracula, Nord, Gruvbox, Catppuccin, Tokyo Night, Rose Pine, Kanagawa and more) | Each was adjusted and approved by eye in a real Claude Code pane: prompt block, gray text, borders, accent, diffs. The result line says `(tuned)` |
| Everything else | The other themes that ship with Ghostty, and any in `~/.config/ghostty/themes/` | The default rules the hand-tuned batch converged on. The result line says `(house style)` |

**Most themes are not hand-tuned.** Ghostty ships about 800 themes from the iTerm2-Color-Schemes collection, and only 39 of them have been adjusted and approved by eye. The rest get the default rules and have not been looked at one by one, so some will have weak contrast or an accent that does not suit them. If one you like looks off, `pane-colors tune "<name>"` lets you fix it in a minute, and `--original` applies it exactly as published.

Light themes work but none is hand-tuned yet.

## Tune a look yourself

Don't like how a look came out? Run `pane-colors tune Dracula` in a plain terminal pane. It draws a Claude Code screen in the look and lets you change it live:

| Key | Does |
| --- | --- |
| ↑ ↓ | pick an element: prompt block, gray text, input border, accent, mascot, diffs, changed words, background, text |
| ← → | step that element through colors made from the look |
| - + | weaker or stronger |
| Tab | switch to the code colors and back |
| a | approve: saved exactly as shown, and used from then on |

`pane-colors tune --codex` does the same for how a look comes out in Codex. Your versions are saved in `~/.config/pane-colors/tuned/`, never inside the install, so updates leave them alone. The [reference](docs/reference.md#tuning-a-look) has the full key list.

## Commands

| Command | Effect |
| --- | --- |
| `pane-colors apply <name> [options]` | Apply a look: one of yours, a hand-tuned one, or any theme that ships with Ghostty. `--original` gives the theme as published |
| `pane-colors set [options]` | Change only the colors named in the options |
| `pane-colors reset` | Return to the colors in the Ghostty config |
| `pane-colors info` | What this pane is wearing, what was changed on top, and which of the agent's colors follow it |
| `pane-colors list`, `themes [words]`, `show <name>` | The hand-tuned looks, a search of all looks, one look's colors. Your favorites come first, marked with a ★ |
| `pane-colors favorite [name]`, `unfavorite [name]`, `favorites` | Keep a look as a favorite, take one off, list them. With no name, the look the pane has on. `--claude` or `--codex` keeps it for that agent only |
| `pane-colors random [--favorites]` | Apply a look picked at random from what `list` shows, or from your favorites only |
| `pane-colors tune [looks] [--codex]` | Change looks live with the arrow keys and save them |
| `pane-colors example` | For an agent: the steps that put every kind of text it draws on screen, so looks can be compared in place |
| `pane-colors preview` | A test card in the pane's current colors |

Options for `apply` and `set`: `--bg`, `--fg`, `--cursor` (each `'#RRGGBB'`), `--ansi N='#RRGGBB'` for one palette slot, and `--role TOKEN='#RRGGBB'` for one of Claude Code's own colors.

## How it works

Ghostty lets a program change a pane's colors at runtime: background, text, cursor and a 256-slot palette. `pane-colors` writes those to the pane's terminal device, found from the process that called it, never from window focus. Codex already draws nearly everything from those colors. Claude Code does not, so the **Pane colors** theme points each of its interface colors at a spare palette slot, and a look fills the slots. The [reference](docs/reference.md) covers what can and cannot be recolored, the default rules, and how a Codex pane is found.

## What it runs and touches

Everything happens on your Mac. There is no network access, no telemetry and no account.

| It | What | Why |
| --- | --- | --- |
| Runs | `/bin/ps` | To find the terminal a session is in, and which program is running there |
| Runs | `/usr/bin/osascript`, talking to Ghostty only | To read pane titles when Codex asks (that is how its pane is found), and to have Ghostty tell the agent that the colors changed |
| Writes to | The pane's terminal device | The color escape sequences themselves |
| Writes | `~/.local/state/pane-colors/` | A log with one line per action (time, terminal, look) and the look each pane is wearing |
| Writes | `~/.config/pane-colors/` | Only when you save something: looks you approve in `tune`, your verdicts, your own presets, your favorites |
| Reads | Ghostty's theme files, its own `tuned/` looks, and the theme name in `~/.claude/settings.json` | To resolve a look by name, and for `pane-colors info` |

`pane-colors example` also has the agent write one small scratch file in the system's temporary folder so that a diff is on screen. The installer's changes are listed in the [reference](docs/reference.md#what-is-installed-where). The [privacy statement](docs/privacy.md) says the same in one paragraph.

## Limits

- macOS and Ghostty only. tmux and other multiplexers are not handled.
- A Codex pane must have been started after the installer ran. Otherwise the command says so and changes nothing; it does not guess.
- Codex must run the command on its own line (no `cd`, pipes or redirections). The skill says this.
- If the same Codex thread is open in two panes, the command refuses to pick one.
- Colors belong to the pane and stay after the agent exits. Run `pane-colors reset` at the prompt to clear them.
- An unfocused split is dimmed with the configured theme background, not the new one.
- Selection, bold and cursor-text colors cannot be set per pane in Ghostty 1.4.

## Uninstall

```
~/.pane-colors/uninstall.sh
```

It removes the links, the theme file and the Codex rule, and tells you about the two settings it leaves for you. Then delete `~/.pane-colors`.

## Support

Questions and bug reports go to [GitHub issues](https://github.com/sudoLuko/pane-colors/issues). For a bug, include the output of `pane-colors info` and the versions of Ghostty and of the agent you use.

## Credits

The color themes themselves are not ours. They ship with Ghostty, which bundles them from [iTerm2-Color-Schemes](https://github.com/mbadolato/iTerm2-Color-Schemes), and each belongs to its author. `tuned/` holds adjusted copies of 39 of them, and the looks page embeds their colors to draw the previews.

Built with [Claude Code](https://claude.com/claude-code). Every look in the hand-tuned set was adjusted and approved by eye.

Claude Code is a product of Anthropic and Codex of OpenAI. This project is not affiliated with either, or with Ghostty.

## Licence

[MIT](LICENSE)
