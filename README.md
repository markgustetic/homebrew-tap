# markgustetic/tap

A [Homebrew tap](https://docs.brew.sh/Taps) for my tools.

```bash
brew tap markgustetic/tap
```

## Casks

| Cask | Description |
|------|-------------|
| [`pomodoro-count`](https://github.com/markgustetic/pomodoro-count) | macOS menu bar app that counts pomodoros you finish on external hardware |

```bash
brew install --cask --no-quarantine markgustetic/tap/pomodoro-count
```

`--no-quarantine` is needed because the app is not signed with an Apple
Developer ID, so macOS would otherwise block its first launch.

## A note for maintainers

The cask files here are **generated**. Each release of the source project
renders its own template and pushes the result to this repo — so edits made
directly here are overwritten by the next release. Change the template in the
source repo instead:
[`packaging/homebrew/`](https://github.com/markgustetic/pomodoro-count/tree/main/packaging/homebrew).
