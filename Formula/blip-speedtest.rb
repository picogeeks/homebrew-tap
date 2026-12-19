class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.7.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "c4c8ad75d1d4cc014357c0525d707648401cef1d20233954a203729a0f954b64"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "d5ceabd4bbb9744b3d0ab1f514ade93268f0cdfd164de1b32499681544b02ce9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "61f2a67d1df9f41689474be325473dd3ae9bfead3a6d3f2ecb31a0c0036cc77a"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "fb990a56a2271ae8980b87364102565b23cdeb28719ddf902405425b9a97d9f4"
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
