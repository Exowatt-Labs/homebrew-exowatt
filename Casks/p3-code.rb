require_relative "../lib/private_strategy"

cask "p3-code" do
  version "0.1.10-exowatt.2254"
  sha256 "ae8e81c393b363a0bccb3a1cad0555d463a7ed64c0417a1f6154b7c73382572c"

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
