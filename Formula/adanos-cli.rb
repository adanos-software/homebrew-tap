class AdanosCli < Formula
  desc "Comprehensive CLI for the Adanos Market Sentiment API"
  homepage "https://adanos.com"
  version "1.36.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.0/adanos-cli-1.36.0-darwin-arm64.tar.gz"
      sha256 "ad54dd4d6664a3c2e99bac1852fe8430fd20d4b126757f1626462107023084b8"
    else
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.0/adanos-cli-1.36.0-darwin-x86_64.tar.gz"
      sha256 "0edb5e21b557cd51d77648a1ac0b46a4e409ad6a1cbbd8c76dadc3b1c0349af8"
    end
  end

  on_linux do
    url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.0/adanos-cli-1.36.0-linux-x86_64.tar.gz"
    sha256 "71fc65bf6a2d73cb1a322840f350ec038955c42ace596b0dec53357884832a09"
  end

  def install
    bin.install "adanos"
  end

  test do
    assert_match "adanos", shell_output("#{bin}/adanos --help")
  end
end
