class Mailgator < Formula
  desc "Transparent IMAP/SMTP proxy with permission-based email filtering"
  homepage "https://mailgator.io"
  version "0.0.0" # __VERSION__
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-amd64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # __SHA_DARWIN_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # __SHA_DARWIN_ARM64__
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-amd64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # __SHA_LINUX_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # __SHA_LINUX_ARM64__
    end
  end

  def install
    binary = Dir["mailgator-*"].first || "mailgator"
    bin.install binary => "mailgator"
  end

  test do
    assert_match "mailgator v#{version}", shell_output("#{bin}/mailgator version")
  end
end
