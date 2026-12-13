class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.0/tx-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0489b8ded5eb5f48c3dc4474abeaab5e4b276a91db7820c7ac54693736855a5b"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.0/tx-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5ae7463ebe0a18815f7c210874c3564e7e294a03a563d86a50be4fc33efd81e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.0/tx-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98741ea3af65260bce40904d4fd34ed0c6477840731e8dfeb7fe315d0df6a8de"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.0/tx-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d26967dcc36e89e3a5a824e5b68e574ea1ecfc9dd5bc8aa90e17144cc168040"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
