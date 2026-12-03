# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.9/pg-sprite_0.5.9_darwin_arm64.tar.gz"
      sha256 "5b16c117b665eec8530a4e4bf32db1960b47ba6a686610f17bf13cf67ed287d5"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.9/pg-sprite_0.5.9_darwin_amd64.tar.gz"
      sha256 "ff05f8ceffe0470c2fb67130e2a43f7165eec53abf0c3916974f5f83d836807b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.9/pg-sprite_0.5.9_linux_arm64.tar.gz"
      sha256 "29a2f64d878186e780c83cfa82b4920902472e8078ea45c07ff2b4fa18f406fc"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.9/pg-sprite_0.5.9_linux_amd64.tar.gz"
      sha256 "568c0fd42967b980e714d87c5a25568ff49a7c0bb367ba8d81afae71a46b3ca3"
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
