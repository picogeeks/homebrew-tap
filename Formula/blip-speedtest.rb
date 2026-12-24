class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.10.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "8d2286a962c7ecd177ae0951d0579f3754cbabed85925e8ae7bfffac593598cd"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "7ee9639a3fc666b183025a644c1399e98f9a836fe3b6ef03b4b862641f6b9baa"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "ccbc874a1374f7fa93f3c1dbd4faf4618cb1984e76fccf81f15a5337cfa76261"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "fc2e1f8080e5ac1723838807aa25855669cd8f860e9623c5f10b4a4aa9de477a"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.10.2/blip.1"
    sha256 "ad3a09732e5574f1e2a023438d08f74497ca55caac362ca7b941ca63ecf08c69"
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
