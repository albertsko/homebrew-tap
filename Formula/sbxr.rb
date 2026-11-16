class Sbxr < Formula
  desc "Run OCI images as small virtual machines with libkrun"
  homepage "https://github.com/albertsko/sbxr"
  url "https://github.com/albertsko/sbxr/releases/download/v0.1.0/sbxr_darwin_arm64.tar.gz"
  sha256 "3840c48385b8b1f398185d0036eceeeec799662572c93ee5ba60bfff94c3285e"
  license "MIT"

  depends_on arch: :arm64
  depends_on "libkrun"
  depends_on macos: :sequoia

  def install
    # Hardened runtime would drop the DYLD_* variables that libkrun needs.
    system "codesign", "--force", "--sign", "-", "--entitlements", "entitlements.plist", "sbxr"
    bin.install "sbxr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbxr --version")
  end
end
