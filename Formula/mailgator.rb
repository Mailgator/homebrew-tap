class Mailgator < Formula
  desc "Transparent IMAP/SMTP proxy with permission-based email filtering"
  homepage "https://mailgator.io"
  version "0.1.2" # __VERSION__
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-amd64"
      sha256 "cf57c70cd5882e892c3adbc2ee270691df6ff0a67415c679b7cbf905638d5d6a" # __SHA_DARWIN_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-arm64"
      sha256 "76427cded1a2085946c190afea36afe305c9a51b6f8689bf218f6d04246fcd7f" # __SHA_DARWIN_ARM64__
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-amd64"
      sha256 "518335c0468edf14d8c3b16191bcfc270c83869c5cec538d5a283de84ce9f64a" # __SHA_LINUX_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-arm64"
      sha256 "7e26759eea0061a0422e3edad1c488f160e056f330cb0f9b28541c199fec7c36" # __SHA_LINUX_ARM64__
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
