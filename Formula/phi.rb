# frozen_string_literal: true

# Written by Exowatt-Labs/phi scripts/publish-homebrew.mjs on every LKG promotion. Do not edit.
class Phi < Formula
  desc "Exowatt's coding agent, a fork of pi"
  homepage "https://github.com/Exowatt-Labs/phi"
  version "1.4.0-exo.59"
  license "MIT"

  livecheck do
    skip "Published by the phi LKG promotion"
  end

  on_macos do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.59/phi-darwin-arm64.tar.gz"
      sha256 "41fb0f6007a878765a7d9d77a99b50cb5987e973af35f345eb0faed626227310"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.59/phi-darwin-x64.tar.gz"
      sha256 "2005b7885cbcefed6ac18dd3527c4d108223177efd308a45b214c950af8a4720"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.59/phi-linux-arm64.tar.gz"
      sha256 "04d86f3d0aa8328d77a633ef1919629f2e416802ec376c731ed7ac0a616c1156"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.59/phi-linux-x64.tar.gz"
      sha256 "601bc0a4701943f14ff953720c1be7f5defbf64e1ef255dff0b0802e1ad23e46"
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
