class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.1/tx-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "aad3281c20be061347c065f212c690589704912b82ea4931bcdf56778b482a47"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.1/tx-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "c3a55cbc823a6ef0639d3d94123dbf61060f9be56e7fe7760f45a8ab891a3bcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.1/tx-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef740d8484009640f600a18043ba9c8a4992c6e8d2c97e069a1e429b612f6210"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.1/tx-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8ea8c6f5560f095ff27401b21f5f134b7798755dd8f9c37eddfb9ad4f3bc5cb"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
