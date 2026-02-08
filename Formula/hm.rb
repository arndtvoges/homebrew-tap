class Hm < Formula
  desc "Natural language shell commands powered by Claude"
  homepage "https://github.com/arndtvoges/hm"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/arndtvoges/hm/releases/download/v1.0.0/hm"
      sha256 "2a0d2179a64c64c01e558e19c0d2093ed1d7e93a8b88227d0cd84f5a30bf48e0"
    end
  end

  def install
    bin.install "hm"
  end

  test do
    assert_match "hm", shell_output("#{bin}/hm --help 2>&1", 1)
  end
end
