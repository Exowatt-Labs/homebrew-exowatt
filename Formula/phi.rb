# frozen_string_literal: true

# Written by Exowatt-Labs/phi scripts/publish-homebrew.mjs on every LKG promotion. Do not edit.
class Phi < Formula
  desc "Exowatt's coding agent, a fork of pi"
  homepage "https://github.com/Exowatt-Labs/phi"
  version "1.4.0-exo.58"
  license "MIT"

  livecheck do
    skip "Published by the phi LKG promotion"
  end

  on_macos do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.58/phi-darwin-arm64.tar.gz"
      sha256 "b11926c5fc7f4af85162824c98fa31d3edae82103e9336d8e6eded82382172c5"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.58/phi-darwin-x64.tar.gz"
      sha256 "a4f10d6686deeb30a8de7004bd550c5b659a27677c11025014ff453b0a2d340f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.58/phi-linux-arm64.tar.gz"
      sha256 "329e28ba452c64e19dabfdb12a8473fd45a2f9927086cc0bcb8f8789368124d3"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.58/phi-linux-x64.tar.gz"
      sha256 "76d5cf1eb9e8729ef5f02afac7291e0d8362db08394d21df8714f90b799393c9"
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
