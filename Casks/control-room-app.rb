cask "control-room-app" do
  version "0.1.0"
  sha256 "4c607810d7476533f339fa232de22c01663694484afe4c82692e0b85d297eb31"

  url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ControlRoom-#{version}.zip"
  name "Control Room"
  desc "Connect to a Control Room host to manage coding agent sessions"
  homepage "https://github.com/hewigovens/homebrew-tap#control-room"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Control Room.app"
end
