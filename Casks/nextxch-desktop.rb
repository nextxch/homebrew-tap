cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "79732a54b3664727e166fc188e19e0014275548992ecc025e5674486203017de",
         intel: "4904e98ec9622c242f22baa63f85434ad95906f4225d4ba002ce2d4cde9661d6"

  url "https://nextxch.com/downloads/desktop/nextxch-desktop-#{version}-macos-#{arch}.dmg"
  name "nextxch Desktop"
  desc "Offline-first sovereign mail, calendar, contacts, and groupware client"
  homepage "https://nextxch.com/desktop/"

  livecheck do
    url "https://nextxch.com/downloads/desktop/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "nextxch Desktop.app"

  zap trash: [
    "~/Library/Application Support/com.iqmeta.nextxch.desktop",
    "~/Library/Caches/com.iqmeta.nextxch.desktop",
    "~/Library/Preferences/com.iqmeta.nextxch.desktop.plist",
    "~/Library/Saved Application State/com.iqmeta.nextxch.desktop.savedState",
    "~/Library/WebKit/com.iqmeta.nextxch.desktop",
  ]
end
