class Factory < Formula
  desc "Command-line client for your factory: submit work, follow tasks, answer questions"
  homepage "https://github.com/mercurialsolo/factory-releases"
  version "0.3.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.2/factory-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "e115b654bbf9278d3c8b1ff9025e57e19ddfd4baaff0ebbccf6e65bc92bbe9e7"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.2/factory-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "cf7d6ea0063777e24a32e5d382dfe8f1783b32a86da18683079c20b8d399bab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.2/factory-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9bc7023a2de76808de442f3504d81297aeca4c14f052dee11edac5c550ac609"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.2/factory-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7205f6dc2014dee8ca8f25af9065dae8a5d9951b35467449dc7fd4c15246dde"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
