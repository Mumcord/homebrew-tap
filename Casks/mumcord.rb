cask "mumcord" do
  arch arm: "aarch64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "d4b43da5c79937b9d6c6bae6b2ee6c882cb5220cd4e37d4eb5d316b9b6be7d22",
         intel: "75149adb6f5ebaeed9f4e1feb3fa0fadf75350321d414c7c0a76f5ab5756bf12"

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
