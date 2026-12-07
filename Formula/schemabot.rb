# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Run: gh workflow run bump-formula.yaml -f repo=block/schemabot -f formula=schemabot -f tag=<tag>

class Schemabot < Formula
  desc "Safe schema changes at the speed of agents"
  homepage "https://github.com/block/schemabot"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/schemabot/releases/download/v0.1.92/schemabot_0.1.92_darwin_arm64.tar.gz"
    sha256 "792bbf3e20ef0e7d4ab9710367074507683a08d1d20c4434647b967396a0f7d9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/schemabot/releases/download/v0.1.92/schemabot_0.1.92_linux_arm64.tar.gz"
      sha256 "17ef89826228e1a281275919bda9a7482a799476417052ddd0f345e00599d8d8"
    else
      url "https://github.com/block/schemabot/releases/download/v0.1.92/schemabot_0.1.92_linux_amd64.tar.gz"
      sha256 "e0b785852ff3223e0882af6e4bcd7d7e6e14eeba85d9320811ebcb8133f94c2a"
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
