cask "icey" do
  version "0.14.7"
  sha256 "faa9c635782614ae7fd9b03c8854f7788bb9e69e4a85ae0e0398ad80aa01e1ea"

  url "https://github.com/leonardovida/icey/releases/download/v#{version}/Icey-#{version}.dmg"
  name "Icey"
  desc "Menu bar manager for hiding, showing and rearranging menu bar items"
  homepage "https://leonardovida.github.io/icey/"

  livecheck do
    url "https://github.com/leonardovida/icey/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Icey.app"

  uninstall quit: "com.jordanbaird.Ice"

  zap trash: [
    "~/Library/Application Support/Ice",
    "~/Library/Caches/com.jordanbaird.Ice",
    "~/Library/HTTPStorages/com.jordanbaird.Ice",
    "~/Library/Preferences/com.jordanbaird.Ice.plist",
    "~/Library/Saved Application State/com.jordanbaird.Ice.savedState",
  ]
end
