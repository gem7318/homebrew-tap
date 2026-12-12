# gem7318/homebrew-tap

Homebrew casks for gem7318's apps.

## SmallKnock

A Mac menu bar app that shows every open Claude Code question on this Mac and lets you answer from one place. [Source](https://github.com/gem7318/smallknock) · [Guide](https://claude.ai/artifact/MRZgeMsfSf6cnmy8iD6zBZ)

```bash
brew install --cask gem7318/tap/smallknock
smallknock hooks install
```

- `brew upgrade --cask smallknock` updates it.
- `brew uninstall --cask smallknock` quits it and takes its hooks out of Claude Code's settings. Add `--zap` to remove its settings too.
