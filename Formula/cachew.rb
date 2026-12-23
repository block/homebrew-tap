class Cachew < Formula
  desc "Tiered, protocol-aware, caching HTTP proxy for software engineering infrastructure"
  homepage "https://github.com/block/cachew"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/cachew/releases/download/v0.9.0/cachew-darwin-arm64.tar.gz"
      sha256 "badfdd40b638dc280f93783a806c9bea7ce762337afb848ecff830814db22391"
    else
      url "https://github.com/block/cachew/releases/download/v0.9.0/cachew-darwin-amd64.tar.gz"
      sha256 "e6390fa566e730253f1d99841f60e2ec5e3a065cb28a72bc7b604c6dc7a729f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/cachew/releases/download/v0.9.0/cachew-linux-arm64.tar.gz"
      sha256 "d8c5b45a63d0a68b139502ed04fdc0f93ba5b8093290d48dd6b75f3bbd5d20bf"
    else
      url "https://github.com/block/cachew/releases/download/v0.9.0/cachew-linux-amd64.tar.gz"
      sha256 "8454131d30ada093389b378982e353dfc26a79e6eaac8f520e55268e057774f0"
    end
  end

  def install
    bin.install "cachew"
    bin.install "cachewd"
  end

  test do
    system bin/"cachew", "--version"
  end
end
