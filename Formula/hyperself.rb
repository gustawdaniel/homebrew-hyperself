class Hyperself < Formula
  desc "Official CLI client for hyperself.dev and Brain OS"
  homepage "https://hyperself.dev"
  version "2026.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.2/brain-darwin-arm64"
      sha256 "930180079ce29b7f004b843abc37870e565a4e4e0709fc4510d6cab50853a2a7"
    end
    on_intel do
      url "https://github.com/gustawdaniel/brain-cli/releases/download/v2026.12.2/brain-darwin-amd64"
      sha256 "3f66400712351a1dc4dfa180f948620bbd0c7affe552019e34fc81d737cfdaf5"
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
