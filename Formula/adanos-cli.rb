class AdanosCli < Formula
  desc "Comprehensive CLI for the Adanos Market Sentiment API"
  homepage "https://adanos.com"
  version "1.36.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.2/adanos-cli-1.36.2-darwin-arm64.tar.gz"
      sha256 "aad1fdefb243f8666e96a9bb864ed9ef506cbe1c2762df4eca3536aec46a9d73"
    else
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.2/adanos-cli-1.36.2-darwin-x86_64.tar.gz"
      sha256 "ab2d9cbab73b9f9978c0047d970dfeda056eacab5036356c300dc668a81a7fee"
    end
  end

  on_linux do
    url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.2/adanos-cli-1.36.2-linux-x86_64.tar.gz"
    sha256 "d15868f6fd8144637380dbc1e762e7da4f1052944642dc01516b6e003e79bf94"
  end

  def install
    bin.install "adanos"
  end

  test do
    assert_match "adanos", shell_output("#{bin}/adanos --help")
  end
end
