# Exowatt Internal Homebrew Tap

Internal-only casks and formulae for Exowatt tooling.

## Setup

```sh
export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)   # add to your shell profile
brew tap exowatt-labs/exowatt git@github.com:Exowatt-Labs/homebrew-exowatt.git
```

## T3 Code (Exowatt)

Exowatt's internal build of T3 Code (upstream stable + Exowatt patch stack,
built by [Exowatt-Labs/t3code](https://github.com/Exowatt-Labs/t3code)).

```sh
brew install --cask t3-code-exowatt   # installs "T3 Code Exowatt.app"
brew upgrade --cask t3-code-exowatt   # update
```

The token is needed because release assets live in a private repo. Casks here
are updated automatically by the `exowatt-release` pipeline.
