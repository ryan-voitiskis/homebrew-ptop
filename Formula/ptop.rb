class Ptop < Formula
  desc "Lightweight thermal and system monitor for Apple Silicon Macs"
  homepage "https://github.com/ryan-voitiskis/ptop"
  url "https://github.com/ryan-voitiskis/ptop/releases/download/v0.1.0/ptop-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "33cc1193ed83e435ca18a7bbd9062bc012fc8774923dc4fcbd9284ae6e814992"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ptop"
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "ptop #{version}", shell_output("#{bin}/ptop --version")
    assert_match "Hotspot", shell_output("#{bin}/ptop --once")
  end
end
