class BlipSpeedtest < Formula
  desc "Fast, self-contained internet speed test TUI + CLI for your terminal"
  homepage "https://github.com/picogeeks/blip"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-arm64"
      sha256 "18b26fb67dd4fbca40a997726c1e2543b3afc2fc78fbee04833ab2f9dde81857"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-macos-x86_64"
      sha256 "9d97cc7ccbfa535fa6d0b3d146a752e629caa9fb9d1bc47d19d413a7b4974099"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-aarch64"
      sha256 "ac3b55a1639ae162a5e807aa0928324caa49fe50731af2a6247e81eceb9b78a5"
    else
      url "https://github.com/picogeeks/blip/releases/download/v#{version}/blip-linux-x86_64"
      sha256 "d0ac0cd4963b0ffa31edced71a43bb2f2f24a0e825274a934729670e27f3d43b"
    end
  end

  def install
    binary = Dir["blip-*"].first
    bin.install binary => "blip"
    chmod 0755, bin/"blip"
    (man1/"blip.1").write Utils.safe_popen_read(bin/"blip", "--man")
  end

  test do
    assert_match "blip", shell_output("#{bin}/blip --version")
    system "#{bin}/blip", "--doctor", "--offline", "--no-color"
  end
end
