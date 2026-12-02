class BladeCli < Formula
  desc "Fast, Node-free linter for Laravel Blade templates"
  homepage "https://roderio.github.io/blade-rs/"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.0/blade-cli-aarch64-apple-darwin.tar.gz"
      sha256 "df86d084fa34dfcee00781fae5f175e8930ef81a9d26a93c58cf357c178c2bde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.0/blade-cli-x86_64-apple-darwin.tar.gz"
      sha256 "1fb644cb4cb5221ab4557f2581683fb713e428395df3df3b8018eae02b56f66c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.0/blade-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68373b0d19a4b6047b5b03618aa164ff37dc3ea872dd9bb3a8547f25d554344c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.0/blade-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4dde81e729e3b5f5eac4c26fc728ff0f2e85f659b004ec61a767c2c3bf193afa"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "blade"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "blade"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "blade"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "blade"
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
