class Uitop < Formula
  desc "Terminal system monitor for people who don't read process tables"
  homepage "https://github.com/edkf/uitop"
  # PolyForm Noncommercial is not in the SPDX list Homebrew knows.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.1.0/uitop-1.1.0-darwin-arm64.tar.gz"
      sha256 "ff633a861c4548cc053b63de850377e04b51e6f2083ece6686476fedc09396e6"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.1.0/uitop-1.1.0-darwin-x64.tar.gz"
      sha256 "15dc2dae9af6ed89972c7a30cef0d8ab73d8f00010144c76dd870b1c65f5a8a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.1.0/uitop-1.1.0-linux-arm64.tar.gz"
      sha256 "350ec638a8cf148fc061edc0de3fe9d33aad1937f9e2403d429924987f31c298"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.1.0/uitop-1.1.0-linux-x64.tar.gz"
      sha256 "ae0ae6e61c5a3c954fa69fd6da668327f296d08d6fff8d95ff947856346a35de"
    end
  end

  def install
    bin.install "uitop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uitop --version")
  end
end
