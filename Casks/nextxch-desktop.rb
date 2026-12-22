cask "nextxch-desktop" do
  arch arm: "arm64", intel: "x64"

  version "1.8.4"
  sha256 arm:   "7c0f3d6f6f23842b4747d45f2a9c4e7317e5ff2e24a74920013742fd5d9110e2",
         intel: "52d14d1bb43c7f4811c34e6d58624645f69068294e2b6c3291f169f28bb7f396"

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
