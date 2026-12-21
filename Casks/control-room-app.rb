cask "control-room-app" do
  version "0.1.1"
  sha256 "3e890249d4664d5be90391f4e1ac406939316e5cf2e1e108e95759cc8bdf3893"

  url "https://github.com/hewigovens/homebrew-tap/releases/download/control-room-v#{version}/ControlRoom-#{version}.zip"
  name "Control Room"
  desc "Connect to a Control Room host to manage coding agent sessions"
  homepage "https://github.com/hewigovens/homebrew-tap#control-room"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Control Room.app"
end
