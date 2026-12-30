class AdanosCli < Formula
  desc "Comprehensive CLI for the Adanos Market Sentiment API"
  homepage "https://adanos.com"
  version "1.36.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.3/adanos-cli-1.36.3-darwin-arm64.tar.gz"
      sha256 "f7eca95c58c2698b73229bb8d911b88b9881eab87fda29a4e078561f9e094b23"
    else
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.3/adanos-cli-1.36.3-darwin-x86_64.tar.gz"
      sha256 "9aa7c226fb32888911914398bd9393c706577902743f55a0dc26c91994e77aff"
    end
  end

  on_linux do
    url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.3/adanos-cli-1.36.3-linux-x86_64.tar.gz"
    sha256 "b115ca513c260fbccb30d32c70ac9c0748d3a00f492bc09459678e2348e6eb1f"
  end

  def install
    bin.install "adanos"
  end

  test do
    assert_match "adanos", shell_output("#{bin}/adanos --help")
  end
end
