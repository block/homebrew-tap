# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.8/pg-sprite_0.5.8_darwin_arm64.tar.gz"
      sha256 "d5c640724053b6a72353cd1f466f66b874ce6d3d424aeaa0d93bce4a9a3b7185"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.8/pg-sprite_0.5.8_darwin_amd64.tar.gz"
      sha256 "498f2ff7e9238ff4f739e84943141a57976a762a473811c0d581c6e1a5370531"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.8/pg-sprite_0.5.8_linux_arm64.tar.gz"
      sha256 "75e003dd05c7388e1cf58aeb8eadfdd9978edd6172d43a43124577f8c0d65091"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.8/pg-sprite_0.5.8_linux_amd64.tar.gz"
      sha256 "60115fd4d162a4106bc75b51864fd97442e3ab8f593542ac20bddbd84a2be5c9"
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
