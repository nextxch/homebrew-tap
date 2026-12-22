cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.8.1"
  sha256 arm:   "4986322756fcd27b4d81ae0b589cf6880984eac48c3860a466f42a89db3e4f9f",
         intel: "a9cea7dc933bf1e462374350b95cdd9dad42f41ba90db98e65dbe86dc124d95d"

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
