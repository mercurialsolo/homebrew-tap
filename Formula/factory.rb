class Factory < Formula
  desc "Command-line client for your factory: submit work, follow tasks, answer questions"
  homepage "https://github.com/mercurialsolo/factory-releases"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.0/factory-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6d64491db40d37a711d5e9dbdcd63fc2072b385744a531ac5e60c16354193c2"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.0/factory-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "00013ad93bded0d3a3322a39482962461e8439fb52e54cf246ab8dd4eb19e70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.0/factory-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a6d742684d263280e10c68b74e1b341b0019600dfd1f8befdc68645d6f38d7b"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.3.0/factory-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "23151c153c75705f3cd1b6b75674bc6d019054bac170b51bb07b3739e08b53bf"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
