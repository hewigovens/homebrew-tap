cask "ghosttile" do
  version "2.0.11,28"
  sha256 "e20b3dbc928d4a7ea78264fb7e8dd7b5bc975af8b15b705b7ddf1849cd19aa85"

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
