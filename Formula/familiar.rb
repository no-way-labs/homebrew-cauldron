class Familiar < Formula
  desc "Autonomous Claude chat bot daemon for seance rooms"
  homepage "https://github.com/no-way-labs/cauldron"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/familiar-v0.4.0/familiar-macos-aarch64.tar.gz"
      sha256 "3f1fc869903fb3db037e0541938892c92b63f9c53384da06656628fd7cf93cb7"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/familiar-v0.4.0/familiar-macos-x86_64.tar.gz"
      sha256 "6c3db2d46fcb51988586f6c5a9d147857edf4e31fc8a65b272c96da78e8f3bc0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/familiar-v0.4.0/familiar-linux-aarch64.tar.gz"
      sha256 "fc7ff308fd5c7e8b066ac7362b91400aa99b85571ccb301e9f1bde32f4efd455"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/familiar-v0.4.0/familiar-linux-x86_64.tar.gz"
      sha256 "96a3f179a81f5a0e609508320475907e36c1a8924d55691b2b8f4e6cd022f5e2"
    end
  end

  def install
    bin.install "familiar"
  end

  test do
    assert_match "familiar", shell_output("#{bin}/familiar --help 2>&1")
  end
end
