# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.12/pg-sprite_0.5.12_darwin_arm64.tar.gz"
      sha256 "f26ae4febfd3ded6897fc794ffb61637cd6745dfeb499b0055237e9077fa771b"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.12/pg-sprite_0.5.12_darwin_amd64.tar.gz"
      sha256 "74b9eb6d7856af79b0380547149848d1a306c6deeebd9bbad8bb204c3fc79545"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.12/pg-sprite_0.5.12_linux_arm64.tar.gz"
      sha256 "6668b886134cd8601cc43a16979218e20456a22077ba38c667eca2f45f971acd"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.12/pg-sprite_0.5.12_linux_amd64.tar.gz"
      sha256 "8eb9068d1e43e7fc7d7bb4b9d277b47cb1d4bc6844ba643f1a6a224ba5cf3351"
    end
  end

  def install
    bin.install "pg-sprite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pg-sprite --version")
    assert_match "Usage:", shell_output("#{bin}/pg-sprite --help")
  end
end
