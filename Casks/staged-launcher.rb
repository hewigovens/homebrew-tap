cask "staged-launcher" do
  version "1.0.4"
  sha256 "a98c8bd83ee1d21953addd73e10756595160a5172a0ad39c87136cf804b98ee7"

  url "https://github.com/hewigovens/StagedLauncher/releases/download/#{version}/Staged.Launcher.zip"
  name "Staged Launcher"
  desc "Stage Manager workspace launcher"
  homepage "https://github.com/hewigovens/StagedLauncher"

  depends_on macos: :sonoma

  app "Staged Launcher.app"

  zap trash: [
    "~/Library/Application Support/Staged Launcher",
    "~/Library/Preferences/dev.hewig.StagedLauncher.plist",
    "~/Library/Saved Application State/dev.hewig.StagedLauncher.savedState",
  ]
end
