class FurmanMcp < Formula
  desc "MCP server for S3 and SFTP operations (Furman)"
  homepage "https://github.com/fenio/furman"
  version "0.4.3"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-aarch64-apple-darwin"
    sha256 "112c236b3fe489a099fe88a7eac8a1bc5aad0c6d6b5ad587c2ceaf38cde939e6"
  end
  on_intel do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-x86_64-apple-darwin"
    sha256 "b47095180acfca02ead13595c14f8a3cbcd4a837e11392ffc73efc30d0cc9050"
  end

  def install
    bin.install Dir["furman-mcp-*"].first => "furman-mcp"
  end
end
