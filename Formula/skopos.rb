class Skopos < Formula
  desc "Command line tool for OpenSkopos documents: check, fmt, convert, import, ids, export, diff, history, trace, merge, conflicts, resolve, compact, search, show, list, add, edit, supersede and render"
  homepage "https://openskopos.org"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.3/skopos-aarch64-apple-darwin.tar.xz"
      sha256 "8c99424fe76864c1080d2ea5b530f976f4bcd473cae4f02f8c578849d25d00aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.3/skopos-x86_64-apple-darwin.tar.xz"
      sha256 "25c7f797ec6d0e4516294d2d53a72b0886a74512482951026e39ccbb0faf3352"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.3/skopos-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f4ba892c1b98e3a387ed3087dd952ab9f3a0e2c40fb1888b8861073d848125fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.3/skopos-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa6289b94c19cb4f2e6c273e6250a91dee16e3bea6e40e79eaadbdcaf4f0eef3"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "skopos"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "skopos"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "skopos"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "skopos"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
