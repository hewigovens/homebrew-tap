cask "ghosttile" do
  version "2.0.10,27"
  sha256 "72e9ce8fe40859f9f6b1d91ef63b97c7ef5a8cdb4dac75993970b0867af293c8"

  url "https://github.com/hewigovens/ghosttile-cli/releases/download/v#{version.csv.first}/GhostTile-#{version.csv.first}.zip"
  name "GhostTile"
  desc "Hide apps from Dock and Cmd+Tab"
  homepage "https://github.com/hewigovens/ghosttile-cli"

  depends_on macos: :sequoia

  app "GhostTile.app"

  postflight_steps do
    run "GhostTile.app/Contents/Resources/ghosttile-cli",
        base:         :appdir,
        args:         ["--version"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/.config/ghosttile",
    "~/Library/Preferences/dev.hewig.ghosttile.plist",
    "~/Library/Saved Application State/dev.hewig.ghosttile.savedState",
  ]
end
