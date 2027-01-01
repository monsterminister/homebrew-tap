# pixelziege/homebrew-tap

Homebrew casks for my apps.

```bash
brew tap pixelziege/tap
brew trust pixelziege/tap
brew install --cask pixelziege/tap/gklets
```

Homebrew only loads casks from taps you trust, hence the first line (needed once).

| Cask | App |
|---|---|
| `gklets` | [Gklets](https://pixelziege.github.io/gklets/) – shell output on your Mac desktop |

Update with `brew upgrade`. `brew uninstall --zap gklets` also removes the configuration in `~/.config/gklets`.

More projects: [monsterminister.github.io](https://monsterminister.github.io/)
