class Cachew < Formula
  desc "Tiered, protocol-aware, caching HTTP proxy for software engineering infrastructure"
  homepage "https://github.com/block/cachew"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/block/cachew/releases/download/v0.8.7/cachew-darwin-arm64.tar.gz"
      sha256 "d95c5e26de272b1aa007a60d1e940b6d77b8209eff911c910d3d348e91b2e11f"
    else
      url "https://github.com/block/cachew/releases/download/v0.8.7/cachew-darwin-amd64.tar.gz"
      sha256 "825fca1b34ae39e3bbd795f1f18f1d047784ed93a2d1011aa8eba9de0a9e1286"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/block/cachew/releases/download/v0.8.7/cachew-linux-arm64.tar.gz"
      sha256 "2d5f388945d952754bdaea13762b5e6d046a3f24a92141395b001f6471e78c2e"
    else
      url "https://github.com/block/cachew/releases/download/v0.8.7/cachew-linux-amd64.tar.gz"
      sha256 "603fad774d69cdd4916e8423df85b258b34012c8996c6550077f2caf5457b093"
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
