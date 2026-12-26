class FurmanMcp < Formula
  desc "MCP server for S3 and SFTP operations (Furman)"
  homepage "https://github.com/fenio/furman"
  version "0.4.4"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-aarch64-apple-darwin"
    sha256 "0fa460d78c854a50f7bdc301d5ee249db783e85fdcf34601bbded4ce38de4bb9"
  end
  on_intel do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-x86_64-apple-darwin"
    sha256 "eff0736606fa7a57e08371db3b65934acc7e82a9738cdf7c96034267ac72fb5d"
  end

  def install
    bin.install Dir["furman-mcp-*"].first => "furman-mcp"
  end
end
