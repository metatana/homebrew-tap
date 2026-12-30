cask "metatana" do
  version "3.4.0"
  sha256 "509e7d233d7e3a58c8372cfb054ac4f5f82f60433f695ac8f73c138c7e1f8916"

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
