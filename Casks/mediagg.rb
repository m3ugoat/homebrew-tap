cask "mediagg" do
  version "0.4.8"
  sha256 "6d5d7069d6b66a3b7f5038146666630ab06b86e5fe08e710616a0cbf050f3bc6"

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
