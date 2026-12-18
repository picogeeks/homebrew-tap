class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.7.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "bbbaf0a6bf96b873a2c248c707290f32c863991e81a5524d9dfe534eb241b728"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "d88f9e339a5d832c35724e06872e1daefd3a64d36cf77ce547387d2d5630322c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "4c19028312dd68af88d3f8c1072c9679ec6103b465b08a16ded0a2d0d1c0351b"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "eecdec8b69756528cd1ef99d7d1bc038e54f41bc0984d24650c5b12088f6a571"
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
