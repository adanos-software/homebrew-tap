class AdanosCli < Formula
  desc "Comprehensive CLI for the Adanos Market Sentiment API"
  homepage "https://adanos.com"
  version "1.36.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.1/adanos-cli-1.36.1-darwin-arm64.tar.gz"
      sha256 "bf61944afbbb9c7f25dd8af25ed1c1765dae8d9e60a53304c0582b65ee1a29dd"
    else
      url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.1/adanos-cli-1.36.1-darwin-x86_64.tar.gz"
      sha256 "ca3467154b9d8b4491c9b6ae666db9b6c32ef1a0155666f2652b2084b76c9334"
    end
  end

  on_linux do
    url "https://github.com/adanos-software/adanos-cli/releases/download/v1.36.1/adanos-cli-1.36.1-linux-x86_64.tar.gz"
    sha256 "352019f50e884a74cfb7ab9b5e00cbe6e75861614bf115abdb2366314b48537c"
  end

  def install
    bin.install "adanos"
  end

  test do
    assert_match "adanos", shell_output("#{bin}/adanos --help")
  end
end
