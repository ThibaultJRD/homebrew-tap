class Lazyprune < Formula
  desc "TUI to find and delete heavy cache/dependency directories"
  homepage "https://github.com/ThibaultJRD/lazyprune"
  url "https://github.com/ThibaultJRD/lazyprune/releases/download/v0.8.1/lazyprune-v0.8.1-universal-apple-darwin.tar.gz"
  sha256 "9660b29e9275686624500ae8d461868dd08f57e55b62ba0a8272e165ef29c419"
  license "MIT"

  depends_on :macos

  def install
    bin.install "lazyprune"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyprune --version")
  end
end
