# The release workflow of fballiano/drivecraft writes this file.
cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.26.0"
  sha256 arm:   "c0669c23d94418a226348f7d9318dd9144d8281ffefb9f47bce8dcaf2bea4d08",
         intel: "dc6d3de379756100fc7a67ecdafefe559367a081ad5d730bfc1df3cf85cfb4d8"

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
