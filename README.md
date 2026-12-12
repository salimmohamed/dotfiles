<div align="center">

# dotfiles

**My Mac setup: tiling windows, a custom menu bar, and one command that recolors everything.**

<img src=".assets/setup.png" alt="Workspace 1 with T3 Code and Ghostty side by side under a SketchyBar menu bar" width="900">

</div>

---

This is pretty much everything that makes my Mac feel like mine. Most of my work happens in
[T3 Code](https://t3.codes) now, with agents doing the typing (i don't really open an IDE
anymore).

T3 Code is also what ties my machines together. This config is for my MacBook Pro, which is
where I actually sit. From there I run agents on my gaming PC and on my server PC, which runs
Windows but mostly gets used through WSL.

The rest of the setup is about staying out of the way. Windows tile themselves, every app
has its own workspace, and the bar up top shows what I care about without me clicking
anything.

It's a personal setup, so not all of it will make sense for you. Take whatever's useful
(that's how most of it got here anyway).

## What I use

| | App | Config |
| --- | --- | --- |
| Agents | [T3 Code](https://t3.codes) | |
| Terminal | [Ghostty](https://ghostty.org) + [tmux](https://github.com/tmux/tmux) | [`ghostty/`](ghostty), [`tmux/`](tmux) |
| Shell | zsh + [Starship](https://starship.rs) | [`zsh/`](zsh), [`starship.toml`](starship.toml) |
| Windows | [AeroSpace](https://github.com/nikitabobko/AeroSpace) | [`aerospace/`](aerospace) |
| Menu bar | [SketchyBar](https://github.com/FelixKratz/SketchyBar) | [`sketchybar/`](sketchybar) |
| Borders | [JankyBorders](https://github.com/FelixKratz/JankyBorders) | [`borders/`](borders) |
| Notch | [T3 Isle](https://github.com/salimmohamed/t3isle) | |
| Browser | [Ardia](https://ardia.dev) | |
| Notes | [Obsidian](https://obsidian.md) | |
| Music | Spotify + [Spicetify](https://spicetify.app) | [`spicetify/`](spicetify) |
| Launcher | [Raycast](https://www.raycast.com) | [`scripts/raycast-commands/`](scripts/raycast-commands) |

## Workspaces

AeroSpace sends each app to its workspace when it opens, so things are always in the same
place. `⌥` plus the key jumps there.

| Key | What's there |
| --- | --- |
| `⌥1` | T3 Code and Ghostty |
| `⌥2` | Ardia |
| `⌥3` | Obsidian |
| `⌥4` | Messages, Discord and Slack |
| `⌥S` | Spotify |

Move around with `⌥h/j/k/l`, and add `⇧` to move the window instead.

## The bar

The bar is SketchyBar, written in Lua. On the left are the workspaces, with the icons of
whatever's open in each one, updated live as windows move. On the right is how much of my
Claude sub I have left, CPU, what's playing, volume, battery and the date. Clicking the clock
hides everything else when I want a clean screen.

The notch runs [T3 Isle](https://github.com/salimmohamed/t3isle), my fork of
[boring.notch](https://github.com/TheBoredTeam/boring.notch). It shows which T3 Code threads
are waiting on me and lets me answer them without switching windows.

## One theme for everything

Every color comes from one file. `theme tokyo-night` rewrites the bar, tmux, the window
borders, Ghostty, Spotify and a few more, then reloads them. I'm on Tokyo Night right now.
Catppuccin Mocha, Dracula and Nord are in [`theme/themes/`](theme/themes) too, and adding one
is just copying a file and changing the colors. More in [`theme/README.md`](theme/README.md).

<img src=".assets/spotify.png" alt="Spotify themed with Spicetify" width="900">

Spotify gets the same palette through Spicetify. Its own updater is blocked so an update can't
wipe the theme, and a Raycast command handles the update and puts the theme back.

## Install

On a fresh Mac:

```sh
curl -fsSL https://raw.githubusercontent.com/salimmohamed/dotfiles/master/install.sh | bash
```

It installs Homebrew, clones this repo into `~/.config` (backing up anything that's already
there) and runs [`scripts/bootstrap.sh`](scripts/bootstrap.sh). That installs everything in
the [Brewfile](Brewfile), links a couple of files, themes Spotify and starts the bar.
Running it again is safe, and it's how I update a Mac that's already set up.

macOS won't let a script grant Accessibility permissions or sign into apps, so those are
still on you. [SETUP.md](SETUP.md) has the list.

Fair warning, this installs *my* apps. Look through the Brewfile first.

## Credits

A lot of this started as someone else's config:

- [FelixKratz/dotfiles](https://github.com/FelixKratz/dotfiles) for SketchyBar and AeroSpace
- [Tnixc/dots](https://github.com/Tnixc/dots) and [tnixc/nix-config](https://github.com/tnixc/nix-config)
- [khaneliman/dotfiles](https://github.com/khaneliman/dotfiles)
- [ris-tlp/dotfiles](https://github.com/ris-tlp/dotfiles)
- [Mathias Bynens' dotfiles](https://github.com/mathiasbynens/dotfiles) for the macOS defaults
- [Holman's dotfiles](https://github.com/holman/dotfiles)
