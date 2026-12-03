# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.91/schemabot_0.1.91_darwin_arm64.tar.gz"
    sha256 "9e4c1d9027bc34594ca5872175ea1f3c652eb2e7df682aae48549b40cbe17dc8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.91/schemabot_0.1.91_linux_arm64.tar.gz"
      sha256 "799e253e8cfad78a8b008e8bcfb0bdb3951757afd6023eac0cbc236adcd68814"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.91/schemabot_0.1.91_linux_amd64.tar.gz"
      sha256 "cfa3faf4297771eeab62212b813e7d0434c8a96a5b1556fb20fb8f7f1fb9febe"
    end
  end

  def install
    bin.install "schemabot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/schemabot --version")
    assert_match "Usage:", shell_output("#{bin}/schemabot --help")
    assert_match "init", shell_output("#{bin}/schemabot init --help")
  end
end
