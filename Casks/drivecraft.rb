# The release workflow of fballiano/drivecraft writes this file.
cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.18.0"
  sha256 arm:   "692e9e41574a09f8b7867635c02b7833992abd6d0077804017edbf67d67ddc66",
         intel: "1a927a237f53b7caa42805d7404ce6306b43f3e0483428ffab66db549aa7c605"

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
