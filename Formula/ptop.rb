class Ptop < Formula
  desc "Lightweight thermal and system monitor for Apple Silicon Macs"
  homepage "https://github.com/ryan-voitiskis/ptop"
  url "https://github.com/ryan-voitiskis/ptop/releases/download/v0.2.2/ptop-v0.2.2-aarch64-apple-darwin.tar.gz"
  sha256 "4962ce93086938e5bb078e8e1d1caf49a24f8a7bad24613822cbf7b65ec0ef51"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ptop"
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "ptop #{version}\n", shell_output("#{bin}/ptop --version")
    reading = shell_output("#{bin}/ptop --once")
    assert_match "Hotspot", reading
    assert_match "macOS thermal pressure", reading
  end
end
