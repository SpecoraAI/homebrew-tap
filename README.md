# SpecoraAI Homebrew Tap

```sh
brew tap SpecoraAI/tap
brew trust --formula specoraai/tap/specora-verify
brew install specora-verify
```

Installs [`specora-verify`](https://github.com/SpecoraAI/specora-verify), the
independent, offline verifier for AI governance evidence bundles.

Homebrew only loads a formula from a tap outside Homebrew after you trust it.
The `brew trust` line trusts this one formula, not the whole tap, and
`brew untrust --formula specoraai/tap/specora-verify` removes that trust. If
your Homebrew has no `brew trust` command, skip that line.

The formula installs the Sigstore-signed standalone binary from the GitHub
release. Supported: macOS (Apple silicon) and Linux (x86_64). On other
platforms, install from PyPI instead: `pip install specora-verify`.
