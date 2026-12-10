class Tx < Formula
  desc "Search Claude Code session transcripts"
  homepage "https://github.com/chad-loder/tx-rs"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.2/tx-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "ae29dc42b7ee9feee7a8d21f4224483d4bfec054bf658f5bb7e28dc3ce45701c"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.2/tx-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "e784c2913acb0a90bf4bb37b885571273cd950e7d4f190617a13ded3f3b51a7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.2/tx-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f32afdf10645710a169614eec75a46502ff58f5f2218d8e29e3a9a71e9693c82"
    end
    on_intel do
      url "https://github.com/chad-loder/tx-rs/releases/download/v0.1.2/tx-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bdc1445a159504cc3ccaf7a880190efce0e6e9c1fa9c9590eab83ae01bcd06f"
    end
  end

  def install
    bin.install "tx"
  end

  test do
    assert_match "usage: tx", shell_output("#{bin}/tx -h")
  end
end
