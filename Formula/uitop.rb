class Uitop < Formula
  desc "Terminal system monitor for people who don't read process tables"
  homepage "https://github.com/edkf/uitop"
  # PolyForm Noncommercial is not in the SPDX list Homebrew knows.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.1.1/uitop-1.1.1-darwin-arm64.tar.gz"
      sha256 "785678c6bbf6c3c5522b7049831aee0914a5d9b6f18e2fcb0ef2410dcd616c42"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.1.1/uitop-1.1.1-darwin-x64.tar.gz"
      sha256 "4e34b209353211a039ce0bb39d1fea3cc7ff0882fb48169d7a02ad46b02429e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edkf/uitop/releases/download/v1.1.1/uitop-1.1.1-linux-arm64.tar.gz"
      sha256 "a692358b9a8ea797b26f4fab5323258871efe19e7dafeaede3597ab8256a9c61"
    end
    on_intel do
      url "https://github.com/edkf/uitop/releases/download/v1.1.1/uitop-1.1.1-linux-x64.tar.gz"
      sha256 "a388582ca182294fe05f78f0d193acdf0040f0cf26fb8408e825450a14a24fb4"
    end
  end

  def install
    bin.install "uitop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uitop --version")
  end
end
