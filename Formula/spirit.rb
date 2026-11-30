# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Avoid manual edits to `url` and `sha256`; the bump workflow rewrites them.
# Run: gh workflow run bump-formula.yaml -f repo=block/spirit -f formula=spirit -f tag=<tag>

class Spirit < Formula
  desc "Online schema change and data operations for MySQL 8.0+"
  homepage "https://github.com/block/spirit"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/block/spirit/releases/download/v0.17.0/spirit_0.17.0_darwin_arm64.tar.gz"
    sha256 "0673c8ece5b9f17cb1cfb1a77a0b3e8584db48a5f8f7b3db9dced8f2e4154104"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/spirit/releases/download/v0.17.0/spirit_0.17.0_linux_arm64.tar.gz"
      sha256 "0ce54376260e6eca682c72c1f57d0b1394de76bc0014ed62bd24c92f4212e552"
    else
      url "https://github.com/block/spirit/releases/download/v0.17.0/spirit_0.17.0_linux_amd64.tar.gz"
      sha256 "a2f2c014db5c606dcdfb412c768c779e79f9f919da7cd0e15d929d29096b0dfa"
    end
  end

  def install
    bin.install "spirit"
  end

  test do
    system "#{bin}/spirit", "--help"
  end
end
