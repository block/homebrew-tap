# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.11/pg-sprite_0.5.11_darwin_arm64.tar.gz"
      sha256 "1b3e47d886d4681e3205136b71a87c0f97bba21814e3dffb905cab79e0b10181"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.11/pg-sprite_0.5.11_darwin_amd64.tar.gz"
      sha256 "111bb292707d899c1eec213239413885f0284f2d5d15651914f560a805ebb27c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.11/pg-sprite_0.5.11_linux_arm64.tar.gz"
      sha256 "4644ada72953e698ff0557e153eb850002e9975538ac4c98de3621e1e8955564"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.11/pg-sprite_0.5.11_linux_amd64.tar.gz"
      sha256 "4cdccad3532f737b1e2586ee07b1d2a875152681d5954f2d675ac85a9d595279"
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
