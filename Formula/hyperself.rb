class Hyperself < Formula
  desc "Official CLI client for hyperself.dev and Brain OS"
  homepage "https://hyperself.dev"
  version "2026.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.4/brain-darwin-arm64"
      sha256 "131ba865c636683c91ae1266a52b4b2d5bb0bcd959811e58ee1e77eb473762be"
    end
    on_intel do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.4/brain-darwin-amd64"
      sha256 "bf73e862d36f36463ff781fc0db239c1859a793d8a4b2e9fac1898b2c3b1bebf"
    end
  end

  def install
    binary_name = Hardware::CPU.intel? ? "brain-darwin-amd64" : "brain-darwin-arm64"
    bin.install binary_name => "hyperself"
    bin.install_symlink "hyperself" => "brain"
  end

  test do
    system bin/"hyperself", "--version"
    system bin/"brain", "--version"
  end
end
