class Rvrs < Formula
  desc "traceroute, ping, MTR, dig and BGP in one binary"
  homepage "https://rvrs.dev"
  version "0.18.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.3/rvrs-aarch64-apple-darwin.tar.gz"
      sha256 "d8a22d929afb80a7148726c771bc7bf7160d5f406db5e96f4e0c2e86df323ed5"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.3/rvrs-x86_64-apple-darwin.tar.gz"
      sha256 "b55a50f8d4fe7e022feb41a8144cb8167c3cea309c8e894ca4af8e3b062450ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.3/rvrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8c325e4826206596ef86c768d4b8a4b35a7b739e763a7e36a992a5c37816025"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.18.3/rvrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb036beae6ed2a0776b1ebbd3c9a3e760e6eb3cf83babb552bcb12239ad6cc9d"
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
