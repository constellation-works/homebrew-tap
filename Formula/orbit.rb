class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.62.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.62.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "7c61daecc780b9725f274ae6b3b4ed349acc7dd6718deb0cd5bd00990c4a48d9"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.62.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "225a71f4f0bbd0179a7b566aad5dd5db40b49639ae66457736fad52832951bc1"
    end
  end

  def install
    odie "Orbit Homebrew releases currently support macOS only. Use install.sh on Linux." if OS.linux?
    bin.install "orbit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orbit --version")
  end
end
