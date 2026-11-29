class Rvrs < Formula
  desc "traceroute, ping, MTR, dig and BGP in one binary"
  homepage "https://rvrs.dev"
  version "0.17.35"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.17.35/rvrs-aarch64-apple-darwin.tar.gz"
      sha256 "11117c9cdf57298318e28faaf589ee0ed67f3cf72e1b9cffd74ea98214fd7383"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.17.35/rvrs-x86_64-apple-darwin.tar.gz"
      sha256 "fa8f177db23c8705c657a472d3a4a5ee30b6e640f6ccbfc0320262da9c69b9ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.17.35/rvrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "661e1c3fee6bfe0723f689ab54fec26a7a1cea3c1459c166727dafb6872dcd0a"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.17.35/rvrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d4418b669ba6476d4402927944c88db3bdda9d787960eb46f30ed6f202c4e81f"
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
