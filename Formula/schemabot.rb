# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.95/schemabot_0.1.95_darwin_arm64.tar.gz"
    sha256 "367f6c0b625dd895350ea8951e410de6ea62cbe8b8b7b508217a5c8dbbd39806"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.95/schemabot_0.1.95_linux_arm64.tar.gz"
      sha256 "e9d6d01bcfdcd06c52c64e434bd356aa80527fa0aa7cb44c2c8f7f282298161d"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.95/schemabot_0.1.95_linux_amd64.tar.gz"
      sha256 "dc56e8705b79c7e9446686cc436f5a31897ee64d2a0f12f52dd5acb58a304945"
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
