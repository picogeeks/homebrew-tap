class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.7.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "f0cb1e08344f6af12aaa3f7871c33e96d47fb109c617fb3b055b943b9dcc1476"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "3d6428a1c7c586c922e52face62ac24baba73079ad86914c9352bf6a9e80e60b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "d505961c4f7958ab8a7ee8296bf34de1782d903ae41b3b4c25b67b96a7ba319f"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "539c941fb281a97627b28c800762882cec2b5a3f8b940bce1e91417e1be52400"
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
