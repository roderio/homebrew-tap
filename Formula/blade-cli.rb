class BladeCli < Formula
  desc "Fast, Node-free linter and formatter for Laravel Blade templates"
  homepage "https://roderio.github.io/blade-rs/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.2.0/blade-cli-aarch64-apple-darwin.tar.gz"
      sha256 "bb845ab64c0a0d030d53411fe0bd2136a06e0eeb0bede3c1b18444f8a7286aef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.2.0/blade-cli-x86_64-apple-darwin.tar.gz"
      sha256 "56aba0461d4d713908e0d898a5ef3bbf32dfb99834dbff3c77b4ded1cf60248c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/roderio/blade-rs/releases/download/v0.2.0/blade-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7552903509763e5924d55a76e6165169044573cda2bc71efac6182502a5aa8a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/roderio/blade-rs/releases/download/v0.2.0/blade-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "649eb47b45bac442499ac20bd99813c47140beb363e20666f6219b6320a6c1bc"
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
