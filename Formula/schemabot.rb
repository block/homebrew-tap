# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.93/schemabot_0.1.93_darwin_arm64.tar.gz"
    sha256 "33a5964ea8e4a0c089d6618372c462bc489baba2f80d1ccbec8c42d02f2b43aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.93/schemabot_0.1.93_linux_arm64.tar.gz"
      sha256 "b7e0878416dd77431c9a5f761cde460c8b4f87d280f2c451ff74694eba328a4f"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.93/schemabot_0.1.93_linux_amd64.tar.gz"
      sha256 "3c7c73f73d46d17cc0172c6186c64443057763854b16b51ebed4b3b532cc2d4c"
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
