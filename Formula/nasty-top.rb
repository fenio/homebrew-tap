class NastyTop < Formula
  desc "A top-like TUI for bcachefs filesystems"
  homepage "https://github.com/nasty-project/nasty-top"
  version "0.0.12"
  license "GPL-3.0-only"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nasty-project/nasty-top/releases/download/v0.0.12/nasty-top-aarch64-linux.tar.gz"
      sha256 "d06541a55cfc859d74456cdc7ea3dc0596e290eee5278b9cef35bf2a9079a814"
    else
      url "https://github.com/nasty-project/nasty-top/releases/download/v0.0.12/nasty-top-x86_64-linux.tar.gz"
      sha256 "6adaa73a3a9a61581840cd1920a03491c6d6aeef461dae780d838afce4d80826"
    end
  end

  def install
    bin.install "nasty-top"
  end

  test do
    assert_match "nasty-top", shell_output("#{bin}/nasty-top --help")
  end
end
