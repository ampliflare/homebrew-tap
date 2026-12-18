# Ampliflare Homebrew tap

Homebrew casks for [Ampliflare](https://github.com/ampliflare) apps.

```sh
brew tap ampliflare/tap
brew trust --cask ampliflare/tap/mental-menubar
brew install --cask ampliflare/tap/mental-menubar
```

Homebrew 7 only loads casks from taps outside Homebrew's own once you trust
them. `brew trust --cask` trusts just that cask. `brew trust ampliflare/tap`
trusts the whole tap.

| Cask | App |
|---|---|
| `mental-menubar` | [Mental Menubar](https://github.com/ampliflare/mental-menubar): open the menu bar items hidden under the notch |

The [Bump casks](.github/workflows/bump.yml) workflow moves each cask to its
app's latest release, every six hours. To update one right away, run that
workflow by hand from the Actions tab.
