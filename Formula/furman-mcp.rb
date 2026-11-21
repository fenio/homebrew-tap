class FurmanMcp < Formula
  desc "MCP server for S3 and SFTP operations (Furman)"
  homepage "https://github.com/fenio/furman"
  version "0.4.1"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-aarch64-apple-darwin"
    sha256 "5f5a272e5c0b3ea6007c42d15a6ef8fc7550376ee608bbe9aa7030fe0e153833"
  end
  on_intel do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-x86_64-apple-darwin"
    sha256 "40502592c4fca48b8a434e2cb8d3645626469694dd71b8860df51efa4c94c64c"
  end

  def install
    bin.install Dir["furman-mcp-*"].first => "furman-mcp"
  end
end
