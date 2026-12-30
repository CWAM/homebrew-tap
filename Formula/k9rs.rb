class K9rs < Formula
  desc "A Kubernetes terminal UI, a Rust rewrite of k9s"
  homepage "https://github.com/cwam/k9rs"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-aarch64-apple-darwin.tar.xz"
      sha256 "3f2cec892c61adb81b16fa9739644fede2f4623abf82edd65dc205fe6ddadf90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-x86_64-apple-darwin.tar.xz"
      sha256 "235e976ed8c2c5b02371f27cffdf1b7ada1a559941ddae606e16443c18b5f033"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ab55b7b046c24d2b2d651c35c828167309bcd02bda5f8ab97fd21a0f4a0a63e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8be4c01decf08d8a33fc90286db111c94a1f154c0507d7b203d92ffd9c171fa6"
    end
  end
  license any_of: ["Unlicense", "MIT"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "k9rs"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "k9rs"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "k9rs"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "k9rs"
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
