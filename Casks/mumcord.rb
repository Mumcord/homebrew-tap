cask "mumcord" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "ce39b4de1e76e556b563c392e7b3c1f7fc5de7b0909406afc8de78e1e3679265",
         intel: "d88835af0e1bb6cdefcded6ce4abcc8b722204c684b5e34284c97419f7404745"

  url "https://github.com/Mumcord/mumcord/releases/download/v#{version}/Mumcord_#{version}_#{arch}.dmg",
      verified: "github.com/Mumcord/mumcord/"
  name "Mumcord"
  desc "Voice chat client for Mumble servers"
  homepage "https://mumcord.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mumcord.app"

  zap trash: [
    "~/Library/Application Support/app.mumcord.client",
    "~/Library/Caches/app.mumcord.client",
    "~/Library/HTTPStorages/app.mumcord.client",
    "~/Library/Logs/app.mumcord.client",
    "~/Library/Preferences/app.mumcord.client.plist",
    "~/Library/Saved Application State/app.mumcord.client.savedState",
    "~/Library/WebKit/app.mumcord.client",
  ]
end
