class Disksift < Formula
  desc "Lightweight macOS disk usage explorer"
  homepage "https://github.com/abdullahkabakk/DiskSift"
  url "https://github.com/abdullahkabakk/DiskSift/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "36956ced6cce76bac3bbdb581c13b27f51db0706fc99a9fd15f8918663c12498"
  license "MIT"

  depends_on :macos

  def install
    system "make", "all"
    bin.install "build/disksift"
  end

  test do
    assert_match "disksift 0.1.0", shell_output("#{bin}/disksift --version")
    assert_match "Toplam ölçülen alan", shell_output("#{bin}/disksift scan #{testpath}")
  end
end
