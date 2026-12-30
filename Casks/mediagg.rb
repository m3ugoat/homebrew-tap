cask "mediagg" do
  version "0.5.1"
  sha256 "73e7baf827d55f43cf4976294a409cb1bbf307ebb60edb7b7a1a8c86753703b7"

  url "https://github.com/m3ugoat/mediagg-releases/releases/download/mediagg-for-mac/Mediagg-#{version}.dmg"
  name "Mediagg"
  desc "Music, podcasts, films and audiobooks from your device, media servers and feeds"
  homepage "https://mediagg.app/"

  livecheck do
    url "https://github.com/m3ugoat/mediagg-releases/releases/download/mediagg-for-mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mediagg.app"

  zap trash: [
    "~/Library/Application Support/app.mediagg.desktop",
    "~/Library/Caches/app.mediagg.desktop",
    "~/Library/HTTPStorages/app.mediagg.desktop",
    "~/Library/Preferences/app.mediagg.desktop.plist",
    "~/Library/Saved Application State/app.mediagg.desktop.savedState",
    "~/Library/WebKit/app.mediagg.desktop",
  ]
end
