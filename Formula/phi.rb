# frozen_string_literal: true

# Written by Exowatt-Labs/phi scripts/publish-homebrew.mjs on every LKG promotion. Do not edit.
class Phi < Formula
  desc "Exowatt's coding agent, a fork of pi"
  homepage "https://github.com/Exowatt-Labs/phi"
  version "1.4.0-exo.60"
  license "MIT"

  livecheck do
    skip "Published by the phi LKG promotion"
  end

  on_macos do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.60/phi-darwin-arm64.tar.gz"
      sha256 "3cc25830781c7853b6f0cb6d4b8c1c44686bfaded6830107fbae0cd04c1445c9"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.60/phi-darwin-x64.tar.gz"
      sha256 "60c25b6758f5db991770a4839fbc43ada3bc7419a28686d35b4e4973ce1a2dde"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.60/phi-linux-arm64.tar.gz"
      sha256 "b1f82a96d1dd66155fea5f2673aff0199115d9f6ad9e53a91c664a52f78c64c5"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.60/phi-linux-x64.tar.gz"
      sha256 "8449ebe884d8ddb4630ebaf159b7870461594a146a3b9bcd1962ca738001a841"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"phi"
    bin.install_symlink libexec/"phi" => "pi"
  end

  test do
    assert_match version.to_s, shell_output("PI_OFFLINE=1 #{bin}/phi --version")
  end
end
