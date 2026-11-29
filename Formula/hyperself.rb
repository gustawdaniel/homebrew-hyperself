class Hyperself < Formula
  desc "Official CLI client for hyperself.dev and Brain OS"
  homepage "https://hyperself.dev"
  version "2026.11.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.11.15/brain-darwin-arm64"
      sha256 "92c0fcbeade80a27ca7fc9d50958b2156d63102b0a65287c778f5e3cee71b53d"
    end
    on_intel do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.11.15/brain-darwin-amd64"
      sha256 "9b89979d7307935545c783d5f8f8db09a2d063ce4386b37224955aa6e52aac7a"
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
