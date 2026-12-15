# monsterminister/homebrew-tap

Homebrew casks for my apps.

```bash
brew trust monsterminister/tap
brew install --cask monsterminister/tap/gklets
```

Homebrew only loads casks from taps you trust, hence the first line (needed once).

| Cask | App |
|---|---|
| `gklets` | [Gklets](https://monsterminister.github.io/gklets/) – shell output on your Mac desktop |

Update with `brew upgrade`. `brew uninstall --zap gklets` also removes the configuration in `~/.config/gklets`.

More projects: [monsterminister.github.io](https://monsterminister.github.io/)
