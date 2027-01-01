# pixelziege/homebrew-tap

Homebrew casks for my apps.

```bash
brew tap pixelziege/tap
brew trust pixelziege/tap
brew install --cask pixelziege/tap/gklets
```

The first two lines are needed once: Homebrew only loads casks from taps you have added and trust.

| Cask | App |
|---|---|
| `gklets` | [Gklets](https://pixelziege.github.io/gklets/) – shell output on your Mac desktop |

Update with `brew upgrade`. `brew uninstall --zap gklets` also removes the configuration in `~/.config/gklets`.

More projects: [monsterminister.github.io](https://monsterminister.github.io/)
