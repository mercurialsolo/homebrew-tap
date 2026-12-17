class Factory < Formula
  desc "Command-line client for your factory: submit work, follow tasks, answer questions"
  homepage "https://github.com/mercurialsolo/factory-releases"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.1/factory-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1d7342ba1d4e0503a80bef06e6fdb41fc57eecec754de4c61a118b113bd2aa8b"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.1/factory-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "38f0084001182efc0b0e0ffc1d08612a2bddc568daefeceb3d6fe42c78eecffa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.1/factory-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96fdf20c9ca4bd0ef3cbeef217ea6c6377886e5375d3fe279eb1991b4d6ddb46"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.1/factory-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "826a5a7045cecf9187daf1f59e980876d8280b614596f56fe9042e91a04f55c1"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
