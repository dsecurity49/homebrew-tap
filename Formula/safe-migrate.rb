class SafeMigrate < Formula
  desc "Check PostgreSQL migrations against a synchronized database baseline"
  homepage "https://github.com/dsecurity49/safe-migrate"
  version "0.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-aarch64-apple-darwin.tar.gz"
      sha256 "8145dda7a18c63e325369fd36d8d3ca8c01a8a7b6adad21cd29c54af9539b4be"
    end

    on_intel do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-x86_64-apple-darwin.tar.gz"
      sha256 "bf0aa208148008b4cff95cf2e4340e4068571c547a8f979cfb0b71b502881cf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5fb829986f4487a774060f57212d61c7bda35ee626b5a6f6bb47c78fe7128d8c"
    end

    on_intel do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da050a7e366fd39332a2b79c7c4d4b177ee275b4fc776d984d705f04eb0900ab"
    end
  end

  def install
    bin.install "safe-migrate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safe-migrate --version")
  end
end
