class Rvrs < Formula
  desc "traceroute, ping, MTR, dig and BGP in one binary"
  homepage "https://rvrs.dev"
  version "0.20.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.20.1/rvrs-aarch64-apple-darwin.tar.gz"
      sha256 "b07e250b9b404272af4563a2a310b8d3769bcb184f972d9323232abc56c8161b"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.20.1/rvrs-x86_64-apple-darwin.tar.gz"
      sha256 "d8cf09d34e10eef997a6e6c0d28e26bc370e5fffe00b75b0b7ed17a272d00625"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.20.1/rvrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f2a352b5173e7575662320204c0c546e31f9947112792e7406b0c39f0248dcb"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.20.1/rvrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81b67e5d3c51876e94fbdc1d47c3adf719c6d15c0d5195ec360c37498a0e6fdd"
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
