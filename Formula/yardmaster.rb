# Homebrew formula for the CLI and the MCP server. Rendered by packaging/render.sh in
# the release workflow (placeholders filled with the archive checksums), attached to the
# GitHub Release as `yardmaster.rb`, and pushed to bartan34/homebrew-tap as
# `Formula/yardmaster.rb` when the release is published (docs/release.md).
#   brew install bartan34/tap/yardmaster
class Yardmaster < Formula
  desc "Mission control for the AI coding agents on your machine (CLI and MCP server)"
  homepage "https://getyardmaster.app"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.0/yardmaster-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d80d5663d38600399cf023438754a48472ecffa0c4cc783f57324ab48be695e8"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.0/yardmaster-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b744b0e3e2ff9884be7ecdc75ca5a4b7124d204fc24cba45bbb04d2fe25b43ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.0/yardmaster-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32a0dd4bc60e54e36b10ea298d9ba2090cfff4aff2da1a930eb71d70421b878b"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.0/yardmaster-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a62a09f3b0626e362b554ddeef8058f3cc55bdb31c8b97f10ab436b081152ee"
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
