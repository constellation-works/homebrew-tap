class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.59.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.59.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "79fa2eb00019999c54163c8b92a6e94e447ea92955ffd27f0753c3c22b8a17aa"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.59.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "e2c32ead65873f4e59547ca0569121a53749b016103b682ae91f143b5f317c3c"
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
