class Sbxr < Formula
  desc "Run untrusted Docker workloads in isolated libkrun VMs"
  homepage "https://github.com/albertsko/sbxr"
  version "0.1.2"
  url "https://github.com/albertsko/sbxr/releases/download/v0.1.2/sbxr_0.1.2_darwin_arm64.tar.gz"
  sha256 "7ae2add81d2d8ec641452b8ffb6c24a7c24173e0337fb47d634465b903179536"
  depends_on :macos
  depends_on arch: :arm

  # Complete corresponding source for the bundled GPL-2.0-only guest kernel.
  resource "guest-kernel-source" do
    url "https://github.com/albertsko/sbxr/releases/download/guest-kernel-v6.18.65-sbxr.2/sbxr-kernel-v6.18.65-sbxr.2-source.tar.gz"
    sha256 "afb49dd113af693b61e05fb41f7e287a410fbcb865428416e0f6608b467bd92f"
  end

  def install
    prefix.install "bin", "libexec"
    odie "keychain helper digest mismatch" unless Digest::SHA256.file(libexec/"sbxr/sbxr-keychain-helper").hexdigest == "d998ce723e7dd87389f544ed7f736c5a9d7eac4844cdddeb89b5f73d66ae6b27"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbxr --version")
  end
end
