class Covenant < Formula
  desc "Membership signing ceremony CLI"
  homepage "https://github.com/no-way-labs/cauldron"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/covenant-v0.3.0/covenant-macos-aarch64.tar.gz"
      sha256 "5991c8d6b8a5464a93e02ecd743df30bb1e50fa05e93c9a9a4e38557d00adc3d"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/covenant-v0.3.0/covenant-macos-x86_64.tar.gz"
      sha256 "1c05ce15190056b4d3832d1a0a6f70150efda97bfaf56b12cb13507d5d320ded"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/covenant-v0.3.0/covenant-linux-aarch64.tar.gz"
      sha256 "a4398ada063ca4b16077cd6899fe6c4b5724ef7c91544dd60b05c6eeccefc461"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/covenant-v0.3.0/covenant-linux-x86_64.tar.gz"
      sha256 "2c2fab16fafae25e3ef087e7ed0bb008121788189a933291144b268c7484b4a3"
    end
  end

  def install
    bin.install "covenant"
  end

  test do
    assert_match "covenant", shell_output("#{bin}/covenant 2>&1")
  end
end
