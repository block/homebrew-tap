# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.94/schemabot_0.1.94_darwin_arm64.tar.gz"
    sha256 "0679dc9725fe0b57326839125f4a35d0ae5b1b72b61d667a28e1f465f5005c46"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.94/schemabot_0.1.94_linux_arm64.tar.gz"
      sha256 "36692afaee6da799b055f378505931b38ae0f35d0e5d248154e88a1a6137d8b7"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.94/schemabot_0.1.94_linux_amd64.tar.gz"
      sha256 "23c0eedfc8513605da7cc73983a8ef3fa99ffee647479bda1dc544e38036be66"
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
