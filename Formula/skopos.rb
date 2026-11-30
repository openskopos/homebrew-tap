class Skopos < Formula
  desc "Command line tool for OpenSkopos documents: check, fmt, convert, import, ids, export, diff, history, trace, merge, compact, search and render"
  homepage "https://openskopos.org"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.1/skopos-aarch64-apple-darwin.tar.xz"
      sha256 "d84eb74e4b3b0b1a60c3ae85e51050187a1ae7f311768e633fecf80060e9058f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.1/skopos-x86_64-apple-darwin.tar.xz"
      sha256 "f9723a756496e9000086573f5c9f35cb3a4261743e1eee0e406f64f4ec92a596"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.1/skopos-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5dac5236ae84f95578290926a344ac7a5ded008b8d837c64f784a957425075c6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/openskopos/openskopos/releases/download/v0.3.1/skopos-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6fada161f8368fd892aabe44eebfed079d7a2221a46e8adee1bd165a3ebc9410"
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
