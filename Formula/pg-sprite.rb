# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.13/pg-sprite_0.5.13_darwin_arm64.tar.gz"
      sha256 "b9cf8daea32fe457e98275dd1705fbb0abcd4acc2e9b2aad767ec1244a28c8e3"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.13/pg-sprite_0.5.13_darwin_amd64.tar.gz"
      sha256 "a2bd90722101ad0ab82ede1ae3b34c4a5d092b96a6c51737824f3211c2bd64a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.13/pg-sprite_0.5.13_linux_arm64.tar.gz"
      sha256 "09bc0bf5c1700efa00bd65328c216adb8d7d375a14b82bd7e074983732c293d8"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.13/pg-sprite_0.5.13_linux_amd64.tar.gz"
      sha256 "ba6ec6095c486e392e0833d55b1ef41bcc895d06d3b6baed3b5c5b4199c426d8"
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
