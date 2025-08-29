class Sar < Formula
  desc "Sync AI Rules - sync AI software rules between different agent rule files using soft links"
  homepage "https://github.com/onee/sync-ai-rules"
  url "https://github.com/onee/sync-ai-rules/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256" # This will need to be updated when you create a release
  version "1.0.0"
  license "MIT"

  def install
    bin.install "bin/sar"
  end

  test do
    system "#{bin}/sar", "--version"
    system "#{bin}/sar", "--help"
  end
end