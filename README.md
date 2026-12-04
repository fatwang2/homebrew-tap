# fatwang2/homebrew-tap

Homebrew casks for apps by [@fatwang2](https://github.com/fatwang2).

## Pulse

[Pulse](https://www.pulseticker.app/) keeps stocks, crypto and prediction markets in your Mac menu bar. Requires macOS 14 or later.

```sh
brew install --cask fatwang2/tap/pulse-ticker
```

Pulse includes a 30-day trial, and a license can be bought at [pulseticker.app](https://www.pulseticker.app/). It updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`.

To remove it along with its settings and caches:

```sh
brew uninstall --zap --cask fatwang2/tap/pulse-ticker
```

The cask is checked every six hours and updated when a new version ships.
