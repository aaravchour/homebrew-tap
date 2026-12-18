# aaravchour/tap

Homebrew tap for [PromptPad](https://github.com/aaravchour/PromptPad), a native Markdown editor for writing prompts to coding agents.

```sh
brew install --cask aaravchour/tap/promptpad
```

Then add `export VISUAL="promptpad --wait"` to `~/.zshrc` and press Ctrl+G in Claude Code (or any tool that opens `$VISUAL`).

PromptPad isn't notarised yet, so the first launch needs System Settings › Privacy & Security › Open Anyway.
