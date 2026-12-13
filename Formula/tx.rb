class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.1/tx-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "5c90a91c1ed7bd06f461233bb64c790639ba130039027a5e802840a18ee5f5f3"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.1/tx-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "b868ee5e5dc692f0368ba5bb66805a80ed68498659301b16cce8c7952e8668bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.1/tx-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b06b7e2384f4dbb063cd1c431684984195eab1642753870d14120b28f8e75d4d"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.2.1/tx-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04c2a61e41b5a4a8d2f253b0f98d6881e44672a3d77cbea7affd8f73bf146e79"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
