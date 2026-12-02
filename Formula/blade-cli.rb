class BladeCli < Formula
  desc "Fast, Node-free linter for Laravel Blade templates"
  homepage "https://roderio.github.io/blade-rs/"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.1/blade-cli-aarch64-apple-darwin.tar.gz"
      sha256 "58dc079e9fd9d955628759ba756c82208fe5728d60571946f209a5feedb348a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.1/blade-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5a2b6233116275d288915a10e35dc26fef1be799eb3774ee7f467811e46ba500"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.1/blade-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b3e555e032d4ed2793555836a9af1c63ccbefa00dbb868c10c9eb0c13c206d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.1.1/blade-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2bb1c5a85d7c1c63200ec22c8aace1f48007fc54016f8339f7e1af3f73dba51d"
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
