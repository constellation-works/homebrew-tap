class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.61.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.61.1/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "2a109e93acddaede77310865ab1823ef54744ae7d120aea37fbdaffa245f96c7"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.61.1/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "7e493b3f2c8c4f64b9e5fb8d9eac2a479a624ec6e058533c84178ced02a3e482"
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
