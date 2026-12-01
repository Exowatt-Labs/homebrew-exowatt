require_relative "../lib/private_strategy"

cask "p3-code" do
  version "0.1.10-exowatt.2248"
  sha256 "f8e92f4a5212a6d5a87fcf0cfd78d67177a6cdb5dc53254f9a41b27b9246e185"

  url "https://github.com/Exowatt-Labs/p3code/releases/download/v#{version}/P3-Code-#{version}-arm64.dmg",
      using: GitHubPrivateReleaseDownloadStrategy
  name "P3 Code"
  desc "Exowatt internal P3 Code build (upstream stable + Exowatt patch stack)"
  homepage "https://github.com/Exowatt-Labs/p3code"

  app "P3 Code.app"

  caveats <<~CAVEATS
    Internal build, notarized by Apple. Requires HOMEBREW_GITHUB_API_TOKEN with access to
    Exowatt-Labs/p3code to download (e.g. export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)).
    Built for Phi v0.83.0-exo.35. An older Phi is updated automatically on launch;
    nothing to do by hand.
  CAVEATS
end
