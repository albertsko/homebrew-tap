class Sbxr < Formula
  desc "Run OCI images as small virtual machines with libkrun"
  homepage "https://github.com/albertsko/sbxr"
  # Placeholder until the first release, see README.md.
  url "https://github.com/albertsko/sbxr/releases/download/v0.0.0/sbxr_darwin_arm64.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
