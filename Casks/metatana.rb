cask "metatana" do
  version "3.3.1"
  sha256 "eba93f103c7090d9a606f068a8b543e5463ef87e27499ef2ae545bb715f7b692"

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
