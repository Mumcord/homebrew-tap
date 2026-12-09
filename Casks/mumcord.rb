cask "mumcord" do
  arch arm: "aarch64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "5166d99e0de0d70d68088a3e8ca04cb84f9d6abf00301c394ae17c9a44cb7a19",
         intel: "f9d610279c993c69646161a90ff4f452558091bd76ebc3137732f8ff4f8fc53f"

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
