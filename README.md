# Exowatt Internal Homebrew Tap

Internal-only casks and formulae for Exowatt tooling.

## Setup

```sh
export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)   # add to your shell profile
brew tap exowatt-labs/exowatt git@github.com:Exowatt-Labs/homebrew-exowatt.git
```

## T3 Code (Exowatt)

Exowatt's internal build of T3 Code (upstream stable + Exowatt patch stack,
built by [Exowatt-Labs/p3code](https://github.com/Exowatt-Labs/p3code)).

```sh
brew install --cask p3-code   # installs "T3 Code Exowatt.app"
brew upgrade --cask p3-code   # update
```

The token is needed because release assets live in a private repo. Casks here
are updated automatically by the `exowatt-release` pipeline.

## Utter

Menu-bar dictation for macOS (Apple silicon, macOS 14+), open source:
[Exowatt-Labs/utter](https://github.com/Exowatt-Labs/utter). Its releases are public, so it
needs neither the token nor the setup above:

```sh
brew install --cask exowatt-labs/exowatt/utter
brew upgrade --cask utter   # update
```

Utter's release pipeline writes `Casks/utter.rb` on each `v*` tag.
