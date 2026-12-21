class ControlRoom < Formula
  desc "Host and manage local coding agent sessions"
  homepage "https://github.com/hewigovens/homebrew-tap#control-room"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ctrld-aarch64-apple-darwin.tar.xz"
      sha256 "88765a74683f8a58b626946436b6a34de06427d4394930709b06bca61bcbcfe2"
    end
    on_intel do
      url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ctrld-x86_64-apple-darwin.tar.xz"
      sha256 "7133893427377fcf8cda1e24f31acd0a938f5b0857213c3a0d595f29182630be"
    end
  end
  conflicts_with "ctrld", because: "both install a ctrld binary"

  def install
    bin.install "ctrld"
  end

  test do
    assert_match "Third-party software in Control Room", shell_output("#{bin}/ctrld notices")
  end
end
