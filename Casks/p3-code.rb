require_relative "../lib/private_strategy"

cask "p3-code" do
  version "0.0.38-exowatt.27"
  sha256 "2ff05b2bf178c1945e95e7d34fdc6fac8826614c22d0ee01e47eb4e24726b47b"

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
  CAVEATS
end
