cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.8.1"
  sha256 arm:   "e86224e5b96c2837b95bff2294a75c0dce8862330d22513d868eb6a34ed7ec85",
         intel: "b237574089c59e7c2fbb6690c260c834f4e50d16dd1f86d032c37901bc1d8f5b"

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
