class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "383534136a5753ea6051e3f83a840c104fee9c71080907cd9b22c4f7b0d8b678"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "3aeab26f8d9b665bc51f6b175c73e9fed150b1e708cffd8c1ea2f09fca900eea"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "badaae6ee031040f4e24894ead6ec71b387f6672254ec256bfdaf924ed8dc307"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "d2c1b5515c028b58c75eae1fced299ef8882fd392454c4e25bd3b15229841259"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.8.1/blip.1"
    sha256 "686f818df0af6a8ef2bee2fcf3bf97589f4a7985a55f0935c3c658832e15b5ef"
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
