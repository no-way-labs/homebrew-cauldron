class Seance < Formula
  desc "Ephemeral encrypted P2P chat CLI tool"
  homepage "https://github.com/no-way-labs/cauldron"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/seance-v0.4.0/seance-macos-aarch64.tar.gz"
      sha256 "791c95cc8d0ddd88233c080bd60a1c185751f6621e1b68c1a7e3ba4f0152fd02"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/seance-v0.4.0/seance-macos-x86_64.tar.gz"
      sha256 "4fd1d5eda344a9db4e68821d098cdecce5d691a18501e51cf5c49030bea73c66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/seance-v0.4.0/seance-linux-aarch64.tar.gz"
      sha256 "4f98e4cf7f3e3ef5a0c64c9897451a8ef529641bf514c766b6cf801fe5d84f56"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/seance-v0.4.0/seance-linux-x86_64.tar.gz"
      sha256 "cbe22d850b9900179b94b4798ad16bfffda8d5d004385e028b581a45d160049b"
    end
  end

  def install
    bin.install "seance"
  end

  test do
    assert_match "seance", shell_output("#{bin}/seance 2>&1")
  end
end
