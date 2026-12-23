class Ptop < Formula
  desc "Lightweight thermal and system monitor for Apple Silicon Macs"
  homepage "https://github.com/ryan-voitiskis/ptop"
  url "https://github.com/ryan-voitiskis/ptop/releases/download/v0.2.1/ptop-v0.2.1-aarch64-apple-darwin.tar.gz"
  sha256 "81687789a8e92417b908e9a315e6bda4580933b37b9b229015c073ee705fa2d1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ptop"
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "ptop #{version}", shell_output("#{bin}/ptop --version")
    reading = shell_output("#{bin}/ptop --once")
    assert_match "Hotspot", reading
    assert_match "macOS thermal pressure", reading
  end
end
