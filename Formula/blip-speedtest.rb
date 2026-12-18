class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.7.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "252b5aa7654cdaa86ae1660e077d398de2ad31c4d1671f105d089d95c3e1a69d"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "0d573f3c5b193bffb49708225f0fb72502ce8b8d57c3899b7ba4cc7d9ca37cd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "6dd010ad4c81182ee5c15036c3bf698b7b43effaa44ac7d514256196ed1336d0"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "c5ff116535d62665332ade4b6f8467b4a92594e1b8b3cc680f991e4cccf1783d"
    end
  end

  def install
    binary = Dir["blip-*"].first
    bin.install binary => "blip"
    (man1/"blip.1").write Utils.safe_popen_read(bin/"blip", "--man")
  end

  test do
    assert_match "blip", shell_output("#{bin}/blip --version")
    system "#{bin}/blip", "--doctor", "--offline", "--no-color"
  end
end
