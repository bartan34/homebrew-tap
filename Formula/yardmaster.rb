# Homebrew formula for the CLI and the MCP server. Rendered by packaging/render.sh in
# the release workflow (placeholders filled with the archive checksums), attached to the
# GitHub Release as `yardmaster.rb`, and pushed to bartan34/homebrew-tap as
# `Formula/yardmaster.rb` when the release is published (docs/release.md).
#   brew install bartan34/tap/yardmaster
class Yardmaster < Formula
  desc "Mission control for the AI coding agents on your machine (CLI and MCP server)"
  homepage "https://getyardmaster.app"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.1.0/yardmaster-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "827feb537201c2a5c052a83a72c3be56e6e8c913ba2d8ee9c88f2971d5ab9ea4"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.1.0/yardmaster-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5adcba4a6c6a21a3703aff066c80fa8ab60f4f658ee7c7948fb2288ccbbd06d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.1.0/yardmaster-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b030c707be1d79d383d0a63e88d4e792e482d15c5a79111e4773c4b51ba0690c"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.1.0/yardmaster-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0872fecdf5b4db2548192f2f138d8ec42ddc3118dc6f29014cd86795de4b4cec"
    end
  end

  def install
    bin.install "yardmaster"
    bin.install "yardmaster-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yardmaster --version")
    assert_match version.to_s, shell_output("#{bin}/yardmaster-mcp --version")
    assert_match "listening", shell_output("#{bin}/yardmaster whois 65500 2>&1", 0)
  end
end
