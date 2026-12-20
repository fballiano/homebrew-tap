# The release workflow of fballiano/drivecraft writes this file.
cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.28.0"
  sha256 arm:   "b366cfe4d34b7be62a8e7d132ad745bf3848fb22778fcb6788504161b029fd7f",
         intel: "78dd053cbb82cc51f8aef1a01a89462fc75d9eabb59cc173107ff8232cd03e06"

  url "https://github.com/fballiano/drivecraft/releases/download/v#{version}/DriveCraft-#{version}-macos-#{arch}.zip"
  name "DriveCraft"
  desc "Sync client for OneDrive, Dropbox, Box and other cloud storage services"
  homepage "https://drivecraft.fabrizioballiano.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DriveCraft.app"

  # The start at login (autostart.rs): launchctl also deletes its
  # plist. DriveCraft runs in the menu bar, so quit it first.
  uninstall launchctl: "io.github.fballiano.drivecraft",
            quit:      "io.github.fballiano.drivecraft"

  # Only the settings and the window state. The synced files in
  # ~/DriveCraft stay.
  zap trash: [
    "~/Library/Application Support/drivecraft",
    "~/Library/Application Support/io.github.fballiano.drivecraft",
    "~/Library/Preferences/io.github.fballiano.drivecraft.plist",
  ]
end
