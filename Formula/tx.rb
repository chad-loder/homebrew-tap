class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.4.0/tx-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "5bc510b070780622f113f6bc13b9aa204e6a38a6c6c873e39679f84a10d75b35"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.4.0/tx-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "fba99ad062b54141870cae287b03f893bd020c06951c7dc3921fb4a30124cdf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.4.0/tx-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "deef10eba1fda12d9ae66016d4716b9846d0d0a4335c1e70dd3c60470e059b7e"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.4.0/tx-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ccfdea9a0ce642f804370c8074411885b4f279008239af1a74113fa5778380c"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
