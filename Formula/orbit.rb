class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.59.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.59.1/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "be4f925578c28294bf66877883f9dab3aebe0f60e21d5dabe629448aaf8a42b0"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.59.1/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "82ee277e4c1bd0a1cbe11b57b0ac46ceed4558ada3a28cefaa9634e143a1ea18"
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
