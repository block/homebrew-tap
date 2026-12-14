# Release metadata is managed by .github/workflows/bump-formula.yaml.
# Avoid manual edits to `url` and `sha256`; the bump workflow rewrites them.
# Run: gh workflow run bump-formula.yaml -f repo=block/ghost -f formula=ghost -f tag=<tag> -f artifact_url=<artifact_url> [-f sha256=<sha256>]
# Bottle CI rebuilds ghost when this formula changes.

class Ghost < Formula
  desc "Product-surface composition fingerprints, checks, review, and comparison"
  homepage "https://github.com/block/ghost"
  url "https://github.com/block/ghost/releases/download/design-intelligence-ghost@0.37.1/design-intelligence-ghost-0.37.1.tgz"
  sha256 "88c1b4825fcbe80fa356a03bf74b2f3c7aff7d4a14b1d76e3da6800247fe4684"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/block/tap"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b0f4e966b690535baeb1b10df3bd1debb481ca3ef059ad78dd132f84e51db926"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "91ae2f5201fc78ee794aaf334830797c385fe70c29918392ffbcccaaf27bcffc"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "deb410d430cdc3543b2faefeb401b50852d9492bb547a036ba0d2c6b2fc56cc6"
  end

  depends_on "node"

  def install
    # The GitHub release tarball already includes dist/ and node_modules/.
    # Homebrew may run install from either the archive root or the package/
    # directory, so copy whichever directory contains the package contents.
    package_root = Dir.exist?("package") ? "package" : "."
    libexec.install Dir["#{package_root}/*"]

    (libexec/"dist/bin.js").chmod 0755
    bin.install_symlink libexec/"dist/bin.js" => "ghost"
  end

  test do
    assert_path_exists bin/"ghost"
    assert_predicate bin/"ghost", :executable?
    assert_match "ghost/#{version}", shell_output("#{bin}/ghost --version")
  end
end
