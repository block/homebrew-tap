# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.90/schemabot_0.1.90_darwin_arm64.tar.gz"
    sha256 "a24acedcfb940f4b6a6cda1964086898e61713a41522e83fb9ef8f3a8046cdc3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.90/schemabot_0.1.90_linux_arm64.tar.gz"
      sha256 "7788f310ac1e47a18f8c6922fb007adcb9bee80bc98231df05c1f50f6c48c490"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.90/schemabot_0.1.90_linux_amd64.tar.gz"
      sha256 "91bedfb980da8dcc2ea9458c2625edc82de17c79b5aca86c2f206f63afb24c9e"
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
