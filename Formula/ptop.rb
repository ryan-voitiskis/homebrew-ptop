class Ptop < Formula
  desc "Lightweight thermal and system monitor for Apple Silicon Macs"
  homepage "https://github.com/ryan-voitiskis/ptop"
  url "https://github.com/ryan-voitiskis/ptop/releases/download/v0.2.0/ptop-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "46f9a48ce98ed01bd0dff375cbc56ac507eae44eb9561fdde56190c4ec62e8bf"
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
