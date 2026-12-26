# Homebrew formula for the CLI and the MCP server. Rendered by packaging/render.sh in
# the release workflow (placeholders filled with the archive checksums), attached to the
# GitHub Release as `yardmaster.rb`, and pushed to bartan34/homebrew-tap as
# `Formula/yardmaster.rb` when the release is published (docs/release.md).
#   brew install bartan34/tap/yardmaster
class Yardmaster < Formula
  desc "Mission control for the AI coding agents on your machine (CLI and MCP server)"
  homepage "https://getyardmaster.app"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.1/yardmaster-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "270635d59cdf6b6ddf1dc4a24c3e687a56eb467e0aaf1ac9ec17a450dd1e9a1c"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.1/yardmaster-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "32df02db41127f6475728a4beb077a40b0be4cffd601574d4062ab561a73d7da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.1/yardmaster-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0529ed773d9df413950b2a299eac142a6ac57ffbd6a5f6e2717cbddb9761061"
    end
    on_intel do
      url "https://github.com/bartan34/yardmaster/releases/download/v0.2.1/yardmaster-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46ec08fbeafcdba49d6423613205f534b7b3dbd1e7e71eec986541943679eb90"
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
