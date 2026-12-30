class K9rsMcp < Formula
  desc "Model Context Protocol server exposing Kubernetes clusters through k9rs's data plane."
  homepage "https://github.com/cwam/k9rs"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "264d5559c34bddaf366cc3daf873e30f7ef88cfcad562cf4322240b7ad6c59e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "7c6749b037a4020e85a991a2ea54adf44c74ed5e44f23f3408c7f56865f181dc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d462893d0cd337da84591b0f074f35d8bc8460f0947806bfa96f2132d854ff08"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwam/k9rs/releases/download/v0.1.0/k9rs-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "10dfac05642526bdf5886b67f94250c7d31e17c3ad94cca316df0725f47a2e85"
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
      bin.install "k9rs-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "k9rs-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "k9rs-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "k9rs-mcp"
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
