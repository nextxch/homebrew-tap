cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.8.2"
  sha256 arm:   "012e42c353206cfdb086dcab47471e9b090a3b568aace7df31e17778f70f0dfc",
         intel: "3131c4c6ca5d7894854aeabf847c24d3e46830c004c51ba70e26567396244ba0"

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
