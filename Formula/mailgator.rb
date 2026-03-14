class Mailgator < Formula
  desc "Transparent IMAP/SMTP proxy with permission-based email filtering"
  homepage "https://mailgator.io"
  version "0.1.0" # __VERSION__
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-amd64"
      sha256 "cda6cbd0df0a0ef641deb553a25a15bbda8a5c6f27eb289b3ed445430bd0120d" # __SHA_DARWIN_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-darwin-arm64"
      sha256 "313e4ba94474d0fd337a4a525034d36cf03709564fa4c7d476c7d62ba39b564f" # __SHA_DARWIN_ARM64__
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-amd64"
      sha256 "7f091a1943f77fd1e87f0f23af0794b5af77469bd356a5a032cdd9dc7a83f771" # __SHA_LINUX_AMD64__
    end
    if Hardware::CPU.arm?
      url "https://cdn.mailgator.io/releases/v#{version}/mailgator-linux-arm64"
      sha256 "930631ea3a59e29df5fa2b5e8868e2e9a714a9480f12dbfa12d5eb8eaa3d4259" # __SHA_LINUX_ARM64__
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
