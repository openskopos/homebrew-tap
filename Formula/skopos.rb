class Skopos < Formula
  desc "Command line tool for OpenSkopos documents: check, fmt, convert, import, ids, export, diff, history, trace, merge, compact, search and render"
  homepage "https://openskopos.org"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.2/skopos-aarch64-apple-darwin.tar.xz"
      sha256 "39fc48e146bb0affe9089f5f48112353392fff1f11295bd6a5f51cd952667733"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.2/skopos-x86_64-apple-darwin.tar.xz"
      sha256 "2860786e3ba844528b5a8b504261841248ab62854588ba91150a5b14f09fd90a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.2/skopos-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aeb61dd6d931b98fbece5007623085bea30cd7de979fbfb9d49163ec405dc420"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.2/skopos-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "20656ac28e6f64169c00f48009806ca3eea35e96850abc76393cb3b52080e7ff"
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
