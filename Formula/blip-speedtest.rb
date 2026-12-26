class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "62960893bfb0a3deb890bce8e00fc775955f432f3c02b8b971a717da34a351c7"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "0d130d76dc5908c90dda5bc011da1dfbe29baf12117a3c4b9c75235e70bc2a61"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "7ad75d99f8b1cba79431668035c6686322b499f71140934bcd5e0c7d3ef87c38"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "2ebe259c1d0782bf50b2680189e20bef78baa3354cc61ce2d11537f62c52a977"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.11.1/blip.1"
    sha256 "87abe123c6d50bc1c20f2c867e605550d521c4cf08f535a4d50431081e732af0"
  end

  def install
    binary = Dir["blip-*"].first
    bin.install binary => "blip"
    chmod 0755, bin/"blip"
    resource("manpage").stage do
      man1.install "blip.1"
    end
  end

  test do
    assert_match "blip", shell_output("#{bin}/blip --version")
    system "#{bin}/blip", "--doctor", "--offline", "--no-color"
  end
end
