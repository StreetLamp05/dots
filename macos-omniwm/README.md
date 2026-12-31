# macOS: OmniWM

A niri-style scrolling desktop on macOS, ported from
[`../linux-niri-mango-dms`](../linux-niri-mango-dms/). Built with OmniWM 0.9.7
on macOS 27.2 (Apple Silicon). SIP stays on.

## Install

Needs [Homebrew](https://brew.sh).

```sh
./install.sh --dry-run   # preview
./install.sh             # apps + config (--no-apps for config only)
~/mac-rice/resume.sh     # turn it on
```

Grant OmniWM Accessibility and Input Monitoring, then choose **Skip Setup**.
Trackpad changes may need a log out and in.

## Turning it off

| Command | Effect |
|---------|--------|
| `Option+Shift+E` | Switch between OmniWM and normal macOS (works in both) |
| `~/mac-rice/pause.sh` | Quit OmniWM, restore the original macOS settings, stop starting at login |
| `~/mac-rice/resume.sh` | Turn it back on, and start at login |
| `~/mac-rice/uninstall.sh` | Pause, then remove OmniWM and the config links; asks before removing the other apps |

The original settings are saved in `~/mac-rice/backup`, which is specific to
each Mac and not tracked here.

## Keys

| Linux | Mac |
|-------|-----|
| Super | Option |
| Super+Ctrl | Control+Option |
| mango's Alt binds (F, E, X, N) | Option+Command |
| mango's Alt+Z scratchpad | Option+Z |

All binds are in `omniwm/init.luau`; layout, gaps, borders and gestures are in
`omniwm/settings.luau`.

## Multiple monitors

In System Settings > Displays, arrange monitors so they touch only at their
corners. Where two sit side by side, OmniWM 0.9.7 hides any window that would
run past the shared edge instead of cutting it off. Then set where they really
stand in OmniWM's Settings > Displays (Custom Arrangement), so the pointer and
shortcuts follow your desk.

## What's here

| Path | What |
|------|------|
| `omniwm/` | OmniWM settings and keybinds |
| `ghostty/` | Terminal, with the look of the Linux kitty config; runs zsh |
| `zsh/` | CachyOS zsh look (Powerlevel10k, Oh My Zsh), used in Ghostty only; `p10k.zsh` is the prompt, copied to `~/.p10k.zsh` |
| `fish/` | Linux config adapted for macOS |
| `screenshot.sh` | Drag-a-box screenshots (`Cmd+Shift+S` or `Option+Shift+S`), saved and copied |
| `toggle/` | Small background helper that listens for `Option+Shift+E`; built on first `resume.sh` |
| `scroll/` | Small background helper that reverses mouse wheels but not trackpads; needs Accessibility for `mac-rice-scroll` |
| `touched-settings.txt` | Every macOS setting this changes |
| `apps-added.txt` | Other apps it installs |

The live config is `~/mac-rice`, not this folder. After changing it, copy the
edited files back here to keep the repo current.
