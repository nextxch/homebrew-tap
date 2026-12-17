cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.2.23"
  sha256 arm:   "13152cb735de78c58ac582ff9d4362986d8b96e3d8973e00ae288729f3a9ef62",
         intel: "ee90e44c3413b6f290c9fba4ecb33c8983116e23613791c3499b3663f3d1a1ed"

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
  depends_on macos: ">= :big_sur"

  app "nextxch Desktop.app"

  zap trash: [
    "~/Library/Application Support/com.iqmeta.nextxch.desktop",
    "~/Library/Caches/com.iqmeta.nextxch.desktop",
    "~/Library/Preferences/com.iqmeta.nextxch.desktop.plist",
    "~/Library/Saved Application State/com.iqmeta.nextxch.desktop.savedState",
    "~/Library/WebKit/com.iqmeta.nextxch.desktop",
  ]
end
