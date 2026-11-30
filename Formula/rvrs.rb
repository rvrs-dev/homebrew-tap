class Rvrs < Formula
  desc "traceroute, ping, MTR, dig and BGP in one binary"
  homepage "https://rvrs.dev"
  version "0.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.0/rvrs-aarch64-apple-darwin.tar.gz"
      sha256 "c1776fe4aaec131e637ee1989e841a90a5b82eaaf49d5be92b9eec398b40e685"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.0/rvrs-x86_64-apple-darwin.tar.gz"
      sha256 "a27a603c19a99ba7966a9e4f57481ab022bbf88ae50686858d0a708ecc27640e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.0/rvrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06e3b956be1a78c1bc7551d496cc2ea235994efb05196fa045aafd9454220c21"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.0/rvrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "688303b12640cc784f044da4029854c7996c3124eda8b1f2e04533c07d7f572b"
    end
  end

  def install
    bin.install "rvrs"
    generate_completions_from_executable(bin/"rvrs", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rvrs --version")
  end
end
