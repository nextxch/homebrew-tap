cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.8.3"
  sha256 arm:   "d0007f68e73e36d400ed1d6e6fa2c650631c26fad8a493351a8e28dbdf751d97",
         intel: "55e10b2acbb65e7e2448ff33e460b46ca8b485b783cb448b77a9f82446582698"

  url "https://nextxch.com/downloads/desktop/nextxch-desktop-#{version}-macos-#{arch}.dmg"
  name "nextxch Desktop"
  desc "Offline-first sovereign mail, calendar, contacts, and groupware client"
  homepage "https://nextxch.com/desktop/"

  livecheck do
    url "https://nextxch.com/downloads/desktop/latest.json"
    regex(/nextxch-desktop[._-]v?(\d+(?:\.\d+)+)-macos-arm64\.dmg/i)
    strategy :json do |json, regex|
      match = json.dig("platforms", "macos-aarch64", "url")&.match(regex)
      next if match.blank?

      match[1]
    end
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "nextxch Desktop.app"

  uninstall quit: "com.iqmeta.nextxch.desktop"

  zap trash: [
    "~/Library/Application Support/com.iqmeta.nextxch.desktop",
    "~/Library/Caches/com.iqmeta.nextxch.desktop",
    "~/Library/HTTPStorages/com.iqmeta.nextxch.desktop",
    "~/Library/Logs/com.iqmeta.nextxch.desktop",
    "~/Library/Preferences/com.iqmeta.nextxch.desktop.plist",
    "~/Library/Saved Application State/com.iqmeta.nextxch.desktop.savedState",
    "~/Library/WebKit/com.iqmeta.nextxch.desktop",
  ]
end
