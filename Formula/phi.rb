# frozen_string_literal: true

# Written by Exowatt-Labs/phi scripts/publish-homebrew.mjs on every LKG promotion. Do not edit.
class Phi < Formula
  desc "Exowatt's coding agent, a fork of pi"
  homepage "https://github.com/Exowatt-Labs/phi"
  version "1.4.0-exo.56"
  license "MIT"

  livecheck do
    skip "Published by the phi LKG promotion"
  end

  on_macos do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.56/phi-darwin-arm64.tar.gz"
      sha256 "82a36429037fe111001f5669b6e5cbac449a30f51db34690c7c7f836751024e2"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.56/phi-darwin-x64.tar.gz"
      sha256 "f7f3e0c12d24cd636c84527ae789a19123b37f4c4a96b21cb004c9a6778d152b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.56/phi-linux-arm64.tar.gz"
      sha256 "fb8be6f09c786e2ab3c7a955af307699eb81e8104e42f78d2e70870b90e4d9e5"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.56/phi-linux-x64.tar.gz"
      sha256 "d96f4098984f320b49b9ca24b2911fd518b29330b09084e88bf7fb83cf96724b"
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
