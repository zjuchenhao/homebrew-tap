cask "winc" do
  version "0.3.601"

  on_arm do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-arm64.dmg"
    sha256 "a96ee65f45f489888e018a5a5efef870ee4f629fca5f163ee1753e329b275bda"
  end
  on_intel do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-x64.dmg"
    sha256 "58d9b0ca9154fe8b76c61f6e5584ab9b1a455b67de989cf4934c232c538a24da"
  end

  name "Winc"
  desc "Desktop editor built with Rust and its own rendering engine"
  homepage "https://winc.si/"

  livecheck do
    url "https://github.com/DEEIX-AI/Winc/releases/latest/download/appcast-macos-arm64.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :big_sur

  app "winc.app"

  uninstall quit: "com.deeix.winc"

  zap trash: [
    "~/Library/Application Support/winc",
    "~/Library/Caches/com.deeix.winc",
    "~/Library/HTTPStorages/com.deeix.winc",
    "~/Library/Preferences/com.deeix.winc.plist",
    "~/Library/Saved Application State/com.deeix.winc.savedState",
  ]
end
