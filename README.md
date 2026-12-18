# w4jnl/homebrew-tap

Homebrew tap for tools from [w4jnl](https://github.com/w4jnl).

```sh
brew tap w4jnl/tap
brew install flok        # herdr-like agent sidebar for tmux — https://github.com/w4jnl/flok
brew install nt          # plain markdown notes, synced by git — https://github.com/w4jnl/nt
brew install mwrelay     # SMTP relay for MotiveWave fills — private repo: needs an SSH key with access
brew install vink        # self-hosted heartbeat and uptime monitor — https://github.com/w4jnl/vink
brew install scout       # the CLI of scout, the trading platform — private repo: needs an SSH key with access
brew install --cask nt-app   # nt for Mac, notarized; macOS 26 or later — https://github.com/w4jnl/nt
```

Formulae and the casks are bumped by `scripts/release.sh` in each project's repository.

Every push touching `Formula/` is installed from source, tested and audited on macOS and Linux
by the `formula` workflow — except mwrelay and scout, whose private repos the runners cannot clone; they only
get `brew style` here and are installed/tested on the dev machine before each bump.
