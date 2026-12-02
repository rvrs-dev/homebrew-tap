class Rvrs < Formula
  desc "traceroute, ping, MTR, dig and BGP in one binary"
  homepage "https://rvrs.dev"
  version "0.19.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.19.2/rvrs-aarch64-apple-darwin.tar.gz"
      sha256 "a391b6547bf5c72b1a977923b684dfe7565d8714a36703aaab97e9e60c5086b7"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.19.2/rvrs-x86_64-apple-darwin.tar.gz"
      sha256 "57a30cc51332639a628f334b394fba0a37499ced23af307cda851b251ba696ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.19.2/rvrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b77a53c4134d47f064f213c8687dfa0b1ce09cefd9ae868e7b041c1bc0a9d6ca"
    end
    on_intel do
      url "https://github.com/rvrs-dev/cli/releases/download/v0.19.2/rvrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "161268faa2f3c836eb7fafb6efdedf698ade1b9ebf705421b295cfbaa96f1625"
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
