cask "mumcord" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "96679cf1b99bbf9433beb878748f7cbf84ddbcc5627f96440e8a340c8b34dbbc",
         intel: "c58dd97f2385b7ec81e9fed1d33865da6445b252d8f6f9e2b6915497998f99bb"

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
