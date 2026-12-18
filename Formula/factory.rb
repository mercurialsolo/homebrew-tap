class Factory < Formula
  desc "Command-line client for your factory: submit work, follow tasks, answer questions"
  homepage "https://github.com/mercurialsolo/factory-releases"
  version "0.3.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.1/factory-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "4e25ffdb9d4430e7bc8359970b97260f5014948a5e61877d002f1963ee611b89"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.1/factory-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "63f5850daa3bc00146f97da6c1a83eecb514764162c9f6428236b6e63e12f490"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.1/factory-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa75dbdb6004c04633c9ec01993e75169c61f331bf986c906f5147db85aa5ed1"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.1/factory-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1eff61e7016b9e4dfb08fafb216a0eca43d8af399aab38079345b9d37db2c192"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
