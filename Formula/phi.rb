# frozen_string_literal: true

# Written by Exowatt-Labs/phi scripts/publish-homebrew.mjs on every LKG promotion. Do not edit.
class Phi < Formula
  desc "Exowatt's coding agent, a fork of pi"
  homepage "https://github.com/Exowatt-Labs/phi"
  version "1.4.0-exo.57"
  license "MIT"

  livecheck do
    skip "Published by the phi LKG promotion"
  end

  on_macos do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.57/phi-darwin-arm64.tar.gz"
      sha256 "825981c19b25458d1220e8aa39801d711bea11b95bc2e780acddfe9d74943d5c"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.57/phi-darwin-x64.tar.gz"
      sha256 "b58a835d77a4c6a08047eeddb3dbb8f9a7036857b7c723aa9057431dcbd8a572"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.57/phi-linux-arm64.tar.gz"
      sha256 "bf03c6557f33242fa515205a42cd1f6a6078c2102f06600f1896ad29526fba45"
    end
    on_intel do
      url "https://github.com/Exowatt-Labs/phi/releases/download/lkg/phi/v1.4.0-exo.57/phi-linux-x64.tar.gz"
      sha256 "4ccbe6f54fe597039954cd7570105477ace3e23c8374bf6a770d9d61f49ec6fe"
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
