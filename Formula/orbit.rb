class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.58.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.58.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "c17fad07860a806e85aff41a8f6f95fe240385a4428675aba739ef7d3dfad3b4"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.58.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "8250b376ca049ec8018d4478bdea8fca371be01d42f59b38fa8c3bf66bd67289"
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
