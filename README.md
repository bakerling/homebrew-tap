# Bakerling for Homebrew

[Bakerling](https://bakerling.com/) is dictation for Mac that works in any app. Hold Fn and talk, and your
words go in wherever your cursor is. It also tidies up rough AI prompts.

```bash
brew install --cask bakerling/tap/bakerling
```

It runs on Apple silicon and Intel Macs with macOS 13.3 or later. Once installed, Bakerling updates itself.

To remove it, along with its settings and history:

```bash
brew uninstall --zap --cask bakerling
```

The cask in this tap is updated automatically after each release. For help, see [bakerling.com](https://bakerling.com/#questions).
