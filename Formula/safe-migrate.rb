class SafeMigrate < Formula
  desc "Check PostgreSQL migrations against a synchronized database baseline"
  homepage "https://github.com/dsecurity49/safe-migrate"
  version "0.17.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-aarch64-apple-darwin.tar.gz"
      sha256 "f0b8b8e6342f65b173ec07a6b4cb39ce330b88186766f756ed9f9e0fa4952dc3"
    end

    on_intel do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-x86_64-apple-darwin.tar.gz"
      sha256 "97b662564606de1cd9d08ee8f66afba527da1a010656d3bf670f6c1f63c62ab8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ef2551e22239a0d89d4dd4591427fa2d2849570e42c635033198fc450d7a2dd"
    end

    on_intel do
      url "https://github.com/dsecurity49/safe-migrate/releases/download/v#{version}/safe-migrate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2215644cc6cccee8d9a0723bd81cc0565aed4882b11affea51c0a9b88e255c10"
    end
  end

  def install
    bin.install "safe-migrate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safe-migrate --version")
  end
end
