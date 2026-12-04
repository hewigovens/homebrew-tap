class ControlRoom < Formula
  desc "Host and manage local coding agent sessions"
  homepage "https://github.com/hewigovens/homebrew-tap#control-room"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ctrld-aarch64-apple-darwin.tar.xz"
      sha256 "14bd859515d5a4408c2f5b49eae9344bc0d51494abd2e41eb9c21e819dd29572"
    end
    on_intel do
      url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ctrld-x86_64-apple-darwin.tar.xz"
      sha256 "1f625bea3be79121f33b3403bbe82103b7c2de535ee25a9e8256055f1d89dc39"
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
