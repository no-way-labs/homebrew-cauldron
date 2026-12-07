class Mitt < Formula
  desc "Encrypted file transfer CLI tool"
  homepage "https://github.com/no-way-labs/cauldron"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/v0.6.0/mitt-macos-aarch64.tar.gz"
      sha256 "20c951215d8dcddc2cfc91137677c23b580f39146be7039df1c3beddf01c444b"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/v0.6.0/mitt-macos-x86_64.tar.gz"
      sha256 "b3176379fe379cdcf033d789a7ccc5d80edc47a067a1667d8dd87ce3424563fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/v0.6.0/mitt-linux-aarch64.tar.gz"
      sha256 "4570ce55bf51da02dc484d33aa5786ba8423609d61e33c4dfa68b50372160b08"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/v0.6.0/mitt-linux-x86_64.tar.gz"
      sha256 "8212cb8a1773ec913f99a53ded6e8620f56856a1b5a63828df774756ca17e494"
    end
  end

  def install
    bin.install "mitt"
  end

  test do
    assert_match "mitt", shell_output("#{bin}/mitt --help 2>&1", 1)
  end
end
