class Hyperself < Formula
  desc "Official CLI client for hyperself.dev and Brain OS"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.1/brain-darwin-arm64"
      sha256 "fe2a075f4542e4a6280dbe340a4654c2cdc549ecaf8c4f962eb7a3ff0d6a5acc"
    end
    on_intel do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.1/brain-darwin-amd64"
      sha256 "e4ef68c3a9eb5b43e4b22f4b4f26c9f1748eb38f354e79b11c9aef663d1b03b0"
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
