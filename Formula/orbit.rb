class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.56.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.56.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "94ef5d02ee88638ca8e04c826620a4b3918ffcbf454e17c1a5bdeba8b38dcfaf"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.56.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "0f486740c68245463de336029b4ef3b245b68d532f6e078cbd3781e2419456ce"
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
