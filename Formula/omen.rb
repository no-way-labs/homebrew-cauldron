class Omen < Formula
  desc "Encrypted, verifiable commit-reveal voting CLI"
  homepage "https://github.com/no-way-labs/cauldron"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/omen-v0.3.0/omen-macos-aarch64.tar.gz"
      sha256 "02d5c1cfa64a4a7e4bbf9db9fc898222ae8ba6ddac8e48fcde70e9ef19bd107a"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/omen-v0.3.0/omen-macos-x86_64.tar.gz"
      sha256 "ad5b026c9e1ad352acb5febac7f0920ec66a55c7295287573e5bb2fc834e511d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no-way-labs/cauldron/releases/download/omen-v0.3.0/omen-linux-aarch64.tar.gz"
      sha256 "fde41b6151966449fdac0247cf9ea672046cce238b357eca82b2d0612d0ed745"
    else
      url "https://github.com/no-way-labs/cauldron/releases/download/omen-v0.3.0/omen-linux-x86_64.tar.gz"
      sha256 "39334c6a87fd1f4e2ccee64266ca263fe36c253156a15df4d6bf30eb29555c53"
    end
  end

  def install
    bin.install "omen"
  end

  test do
    assert_match "omen", shell_output("#{bin}/omen 2>&1")
  end
end
