require_relative "../lib/private_strategy"

cask "p3-code" do
  version "0.1.1-exowatt.185"
  sha256 "2e9280f633471d3d98ac45bde089601e5d806b40060d9ffc9d7a82ab5318945b"

  url "https://github.com/Exowatt-Labs/p3code/releases/download/v#{version}/P3-Code-#{version}-arm64.dmg",
      using: GitHubPrivateReleaseDownloadStrategy
  name "P3 Code"
  desc "Exowatt internal P3 Code build (upstream stable + Exowatt patch stack)"
  homepage "https://github.com/Exowatt-Labs/p3code"

  app "P3 Code.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/P3 Code.app"],
                   sudo: false
  end

  caveats <<~CAVEATS
    Internal unsigned build. Requires HOMEBREW_GITHUB_API_TOKEN with access to
    Exowatt-Labs/p3code to download (e.g. export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)).
    Built for Phi v0.83.0-exo.35. An older Phi is updated automatically on launch;
    nothing to do by hand.
  CAVEATS
end
