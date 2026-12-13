class Sbxr < Formula
  desc "Run persistent microVMs from OCI images"
  homepage "https://github.com/albertsko/sbxr"
  version "0.1.0"

  on_macos do
    url "https://github.com/albertsko/sbxr/releases/download/v0.1.0/sbxr-darwin-arm64.tar.gz"
    sha256 "0315dcb23ca70f083f8d9c85729eec1a811eb72bf323261259533e1aeca4dfaf"

    depends_on arch: :arm64
    depends_on macos: :sonoma
    depends_on "e2fsprogs"

    post_install_steps do
      if_path_exists "sbxr/libkrun.dylib.gz", base: :libexec do
        run "/usr/bin/gunzip", args: ["{{libexec}}/sbxr/libkrun.dylib.gz"], writable_paths: ["sbxr"], writable_base: :libexec
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/albertsko/sbxr/releases/download/v0.1.0/sbxr-linux-amd64.tar.gz"
      sha256 "631a1ce1490e33a04da5d1ff4ebad4c59a2c43da7685782f0a0425d0cf8e0d6f"
    end
    on_arm do
      url "https://github.com/albertsko/sbxr/releases/download/v0.1.0/sbxr-linux-arm64.tar.gz"
      sha256 "fb36517b241c3191478d984be5617b84fc4f851d3f96a2524420efc08cc43ff6"
    end
  end

  def install
    bin.install "bin/sbxr"
    # Keep Homebrew's linkage fixer from rewriting the signed dylib and its checksum.
    system "/usr/bin/gzip", "-n", "libexec/sbxr/libkrun.dylib" if OS.mac?
    libexec.install "libexec/sbxr"
    (share/"licenses/sbxr").install Dir["share/licenses/*"]
    return unless OS.mac?

    %w[debugfs mke2fs].each do |tool|
      (libexec/"sbxr").install_symlink Formula["e2fsprogs"].opt_sbin/tool
    end
  end

  def caveats
    return unless OS.linux?

    "Install your distribution's e2fsprogs and include its sbin directory in PATH."
  end
end
