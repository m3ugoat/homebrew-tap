cask "mediagg" do
  version "0.4.9"
  sha256 "4280d3848dc643912a800149e92174eabdc5d4b137201d175f80a21f5b5cac75"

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
