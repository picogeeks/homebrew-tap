class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "aaabc4ee58bc3d640fe4507f1e71bdf47640e0f324b008b0ce06eaf2bd970903"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "9f774f3c7c55c38782a00d76f633c5d6e4a7e33a08661fa07ca7934fd8d76153"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "ea7c3c024b33fc87da6908ab4391fa340e474efd28f4df3c838afb8f2a8cc57b"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "b8bf9d1a0bba090a0002b157f597cda5d55d32e0364e76263b008096263e5f32"
    end
  end

  resource "manpage" do
    url "https://github.com/picogeeks/blip/releases/download/v0.10.0/blip.1"
    sha256 "319b71db351573ea272f25957544617c73179f75ae8a6e232dea1e3702bdc269"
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
