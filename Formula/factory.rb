class Factory < Formula
  desc "Command-line client for your factory: submit work, follow tasks, answer questions"
  homepage "https://github.com/mercurialsolo/factory-releases"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.0/factory-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ea2f36204ce875e05108aa55a8d07e82db5597035686b90c0ebf2fc990d257c4"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.0/factory-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "9d5fef7dd7050908bfe14bb84615665493254583ee3dd18eb1ddcdf1809bdc01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.0/factory-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84d33421297bdd13e572882781b9c68f80a365fda195dc0e53b3ea4f894512b5"
    end
    on_intel do
      url "https://github.com/mercurialsolo/factory-releases/releases/download/v0.2.0/factory-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "428298444aebea0cf596118a0bc934220e3f62d53941a7449985cc1e58bc16df"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
