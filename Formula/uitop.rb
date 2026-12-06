class Uitop < Formula
  desc "Terminal system monitor for people who don't read process tables"
  homepage "https://github.com/edkf/uitop"
  version "1.0.0"
  # PolyForm Noncommercial is not in the SPDX list Homebrew knows.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.0.0/uitop-1.0.0-darwin-arm64.tar.gz"
      sha256 "4947c0218a404479eb792eb4dd8374f12551b3d4df9c8f1a6d0a5f00ea538c6c"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.0.0/uitop-1.0.0-darwin-x64.tar.gz"
      sha256 "05a5e61abb9b805ad9aabd84baf1a1241bd3c322a59ea41b0a63a3693c28c626"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.0.0/uitop-1.0.0-linux-arm64.tar.gz"
      sha256 "f7a484262488b358d16c8f9bb4dcf46fa4b3d20d437666891dbea9d3022db3db"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.0.0/uitop-1.0.0-linux-x64.tar.gz"
      sha256 "cb13581a2b18c173a0ccbde51f13d800c6585e2c551b7b188de43a6a81f3d9a2"
    end
  end

  def install
    bin.install "uitop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uitop --version")
  end
end
