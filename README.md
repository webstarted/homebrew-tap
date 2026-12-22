# Webstarted Homebrew tap

Homebrew casks for [Webstarted](https://webstarted.com) Mac apps. This repository only holds the install recipes: each one points to the signed installer published by Webstarted.

## Install

```sh
brew install --cask webstarted/tap/webstarted-toolbox
```

| Cask | App |
|---|---|
| `webstarted-toolbox` | [Webstarted Toolbox](https://tools.webstarted.com/toolbox/), a free menu bar hub with widgets for tasks, notes, timers and more |

## Update and uninstall

The app updates itself, so `brew upgrade` skips it unless you pass `--greedy`.

```sh
brew uninstall --cask webstarted-toolbox        # keeps your data
brew uninstall --zap --cask webstarted-toolbox  # also deletes your data
```
