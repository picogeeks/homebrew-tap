class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "e36e4cbc85620e560e31c50d15f5591275c6a7a8b9c8160657693ca3461367c6"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "0cd405eeeca35db0ec27bab08d8ed8e0de5b1e2752f06c5cae5ef680b8fbcc4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "4f4c3ecaf87f2e43f6de3613372ca026fddc39ecb93976b415ef0b7485926371"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "ca1373c0b376b04b184aa60b6c49635deab05fa5fdc6c1c5b4f45475fe71a7a0"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.10.1/blip.1"
    sha256 "f4a757271ceb12a31c82bbe540aa48836d7cf6f8618859b1b1b9dbdc5d19ea85"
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
