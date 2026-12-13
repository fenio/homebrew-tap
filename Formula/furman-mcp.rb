class FurmanMcp < Formula
  desc "MCP server for S3 and SFTP operations (Furman)"
  homepage "https://github.com/fenio/furman"
  version "0.4.2"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-aarch64-apple-darwin"
    sha256 "00efa47c068919c5049325d8277220613208133dd12b5d0ebab040069072cd26"
  end
  on_intel do
    url "https://github.com/fenio/furman/releases/download/v#{version}/furman-mcp-x86_64-apple-darwin"
    sha256 "5e62ca096f8fb5750d123054799b09ca6da7a433cd75a11cca99d028e2108c2d"
  end

  def install
    bin.install Dir["furman-mcp-*"].first => "furman-mcp"
  end
end
