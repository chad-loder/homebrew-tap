class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.3.0/tx-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b0ba31f77d8ca9c4631361ed29d7d6891928ed20159a9a929d6ba7c93f6a533c"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.3.0/tx-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "905de5bb0e8e9dc59af6f93f5bfbcfccd301c0cef980468bfe8ff0ff9ffc0d16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.3.0/tx-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5884d484eacd41878c913beb93b5b0fc31228db13a958886c8dd482e1329b44e"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.3.0/tx-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "513591f6c6d309c9268789a81a3daec1fa1c10a44b28cf664af3ed31ee9d31f0"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
