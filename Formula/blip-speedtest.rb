class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "c153e1a4a7f5c482c9baf29d35be69b079d4e5df46edf54181175e5927153954"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "ecfd9bd0f22fcbc94b534bfd0fa3c361591e99b56def234e55d0322890d5b25c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "524dfee91d58638a97ad89c81f83b10f6e8532339159ff59cbe2e5c19b1a9333"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "336fa66fa7b112ca6f1cfb28e1647ceac4767e902c20631f3df46767580e28c7"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.11.0/blip.1"
    sha256 "a7ad49f88012ecc76a39fbd213916ca7862f2adb6394c8d354765c3d12d78b6c"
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
