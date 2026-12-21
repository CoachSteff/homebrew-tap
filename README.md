# CoachSteff Homebrew tap

Casks for apps by [CoachSteff](https://github.com/CoachSteff). Add the tap once, then install by name:

```sh
brew tap coachsteff/tap
brew install --cask coachsteff/tap/agentshade
```

Or in one step, without tapping first: `brew install --cask coachsteff/tap/agentshade`.

Update with `brew upgrade --cask agentshade`; remove with `brew uninstall --cask agentshade` (add `--zap` to delete its preferences too).

## Casks

| Cask | App | Requires |
|---|---|---|
| `agentshade` | [Agentshade](https://github.com/CoachSteff/agentshade), a screen shade that shows which AI agents are working | macOS 15 Sequoia or later, Apple silicon |
| `dayshade` | [Dayshade](https://github.com/CoachSteff/dayshade), a menu bar app that tints the desktop | macOS 15 Sequoia or later, Apple silicon |

`Casks/dayshade.rb` is updated by `./build.sh release` in the Dayshade repository, and `Casks/agentshade.rb` by `tools/update-cask.sh` in the Agentshade repository; do not edit their version and checksum by hand.

## Licence

BSD 2-Clause (see [LICENSE](LICENSE)). It covers only the cask files in this tap; the apps they install keep their own licences.
