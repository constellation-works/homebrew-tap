class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.57.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.57.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "932d0526e231751c10194f14476ce74f0739981ce2eaf67709ebe731c1c24e45"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.57.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "b8f40df185050f7260a2ac5f76804d220678fd6115a020c4dc9f436df590ece4"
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
