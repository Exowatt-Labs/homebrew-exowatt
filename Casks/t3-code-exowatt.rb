require_relative "../lib/private_strategy"

cask "t3-code-exowatt" do
  version "0.0.37-exowatt.0"
  sha256 "4f28bc915a41064bda6a1f31e98f21bff558e5b76ab75b975a901545234aa0aa"

  url "https://github.com/Exowatt-Labs/t3code/releases/download/v#{version}/T3-Code-Exowatt-#{version}-arm64.dmg",
      using: GitHubPrivateReleaseDownloadStrategy
  name "T3 Code (Exowatt)"
  desc "Exowatt internal build of T3 Code (upstream stable + Exowatt patch stack)"
  homepage "https://github.com/Exowatt-Labs/t3code"

  # Unsigned upstream builds carry the "(Alpha)" product name.
  app "T3 Code (Alpha).app", target: "T3 Code Exowatt.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/T3 Code Exowatt.app"],
                   sudo: false
  end

  caveats <<~CAVEATS
    Internal unsigned build. Requires HOMEBREW_GITHUB_API_TOKEN with access to
    Exowatt-Labs/t3code to download (e.g. export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)).
  CAVEATS
end
