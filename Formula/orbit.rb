class Orbit < Formula
  desc "Local-first agentic workflow engine for agent-driven software delivery"
  homepage "https://github.com/constellation-works/orbit"
  version "0.55.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/constellation-works/orbit/releases/download/v0.55.0/orbit-aarch64-apple-darwin.tar.gz"
      sha256 "03a0aaafba0a8fb699803b46cb600725daeb9743e8502eff167ef9221353958c"
    end

    on_intel do
      url "https://github.com/constellation-works/orbit/releases/download/v0.55.0/orbit-x86_64-apple-darwin.tar.gz"
      sha256 "37ce500945e16ddb6500b230ad517beae0ccfad03030835eb1e12daf17c8db80"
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
