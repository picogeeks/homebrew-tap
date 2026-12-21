class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "75e2f7edbd5ec05ad3ca1b76c3f8eb16ade8104649bb5346a4b1683a8ec762f0"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "74967d7e8e6149b3379bc2ad33b714d641b80da141bdd88a006a701cf472a231"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "2cb4fe4e3ea7dfed0b90a1607016c9072a32e0aeeb70b390562399d5108ba26b"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "6e770aea85dc3699887b1164bda9136a1943149769b800631d4609801e4981c1"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.9.0/blip.1"
    sha256 "ef03a754c7044e31f89c4cf5544e166cd5dd0b114a1c0e6948a6e8d26182d68c"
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
