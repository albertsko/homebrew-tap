class Sbxr < Formula
  desc "Run OCI images as small virtual machines with libkrun"
  homepage "https://github.com/albertsko/sbxr"
  # Placeholder until the first release. See README.md for the update step.
  url "https://github.com/albertsko/sbxr/releases/download/v0.0.0/sbxr_darwin_arm64.tar.gz"
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on arch: :arm64
  depends_on "libkrun"
  depends_on macos: :sequoia

  def install
    # Ad hoc signature with the hypervisor entitlement and without hardened runtime, which would drop DYLD_* variables.
    # The formula has no bottles, so Homebrew never relocates or re-signs the binary.
    system "codesign", "--force", "--sign", "-", "--entitlements", "entitlements.plist", "sbxr"
    bin.install "sbxr"
  end

  test do
    system bin/"sbxr", "--version"
  end
end
