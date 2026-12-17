# The release workflow of fballiano/drivecraft writes this file.
cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.27.0"
  sha256 arm:   "8fd7bb89d65ac37112a9d01f09bd9724e28a0ff17fccc34374fa7aad4b52fcf1",
         intel: "f42924e32262f6f174467a154ca6db66e05da1e51831bada23bf0e32ff674ce6"

  url "https://github.com/fballiano/drivecraft/releases/download/v#{version}/DriveCraft-#{version}-macos-#{arch}.zip"
  name "DriveCraft"
  desc "Open source replacement for the OneDrive, Dropbox, and Box apps"
  homepage "https://drivecraft.fabrizioballiano.com/"

  depends_on :macos

  app "DriveCraft.app"

  # The start at login (autostart.rs).
  uninstall launchctl: "io.github.fballiano.drivecraft",
            delete:    "~/Library/LaunchAgents/io.github.fballiano.drivecraft.plist"

  # Only the settings and the window state. The synced files in
  # ~/DriveCraft stay.
  zap trash: [
    "~/Library/Application Support/drivecraft",
    "~/Library/Application Support/io.github.fballiano.drivecraft",
  ]
end
