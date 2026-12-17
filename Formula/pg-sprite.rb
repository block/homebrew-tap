# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/pg-sprite -f formula=pg-sprite -f tag=<tag>

class PgSprite < Formula
  desc "Online schema change engine for PostgreSQL"
  homepage "https://github.com/block/pg-sprite"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.10/pg-sprite_0.5.10_darwin_arm64.tar.gz"
      sha256 "a9b7f53e5d4ba3d8b433f55428243a8cd1ba30f4329a547d9d9d99d51aeb1672"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.10/pg-sprite_0.5.10_darwin_amd64.tar.gz"
      sha256 "430d6600746e3159c33db384f8773c883917002030fbb102195068a817dcafae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/pg-sprite/releases/download/v0.5.10/pg-sprite_0.5.10_linux_arm64.tar.gz"
      sha256 "150116294c9dccd82e4482931be20dbf4a5fcea9c54ec4b03428b68583df1828"
    else
      url "https://github.com/block/pg-sprite/releases/download/v0.5.10/pg-sprite_0.5.10_linux_amd64.tar.gz"
      sha256 "7a102a528ecc4a1ee9498923079733295ba0b3fdefa69ea37abda2e33ee4f087"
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
