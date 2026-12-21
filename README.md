# homebrew-tap

Homebrew tap of [CoachSteff](https://github.com/CoachSteff).

```bash
brew tap coachsteff/tap
brew install --cask coachsteff/tap/dayshade
```

Upgrade with `brew upgrade --cask dayshade`; remove with `brew uninstall --cask dayshade` (add `--zap` to delete its settings too).

| Cask | What it is |
|---|---|
| `dayshade` | [Dayshade](https://github.com/CoachSteff/dayshade), a menu bar app that tints the desktop. macOS 15 or later, Apple silicon. |

`Casks/dayshade.rb` is updated by `./build.sh release` in the Dayshade repository; do not edit its version and checksum by hand.
