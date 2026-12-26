cask "metatana" do
  version "3.1.0"
  sha256 "67a601933f0c8dcf28eb5148d94602977abe9c16fc06968b42f6bdb30c95941d"

  url "https://updates.metatana.com/stable/v#{version}/MetaTana-#{version}-mac-arm64.dmg"
  name "MetaTana"
  desc "Turn messy movie, TV, and anime folders into a clean, complete media library"
  homepage "https://metatana.com/"

  livecheck do
    url "https://updates.metatana.com/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MetaTana.app"

  uninstall quit: "com.metatana.app"

  zap trash: [
    "~/Library/Application Support/MetaTana",
    "~/Library/Caches/com.metatana.app",
    "~/Library/Caches/com.metatana.app.ShipIt",
    "~/Library/Caches/metatana-updater",
    "~/Library/Preferences/com.metatana.app.plist",
  ]

  caveats <<~EOS
    MetaTana requires macOS 13.3 or later on Apple silicon.
    Zapping removes the MetaTana library, its edits and settings. Your media files are untouched.
  EOS
end
