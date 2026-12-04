class Sbxr < Formula
  desc "Run untrusted Docker workloads in isolated libkrun VMs"
  homepage "https://github.com/albertsko/sbxr"
  version "0.1.3"
  url "https://github.com/albertsko/sbxr/releases/download/v0.1.3/sbxr_0.1.3_darwin_arm64.tar.gz"
  sha256 "e6bf0c87ba70ad26effe28a910eaa6a8873b24776f1ff9b90ea49b617d31cd58"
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
