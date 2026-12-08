class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.60.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.60.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "1fc65f1fd0c765b8a1d3f55860aaf2927f3a3c95b78fb358dff14b157289fdd0"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.60.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "977073bc17092a4bf11f216a0ae6d1f40067c33e357ae9a283932c3e25013d46"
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
