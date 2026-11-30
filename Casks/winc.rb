cask "winc" do
  version "0.2.145"

  on_arm do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-arm64.dmg"
    sha256 "cd28c607f4ac78f3dfc5f70f3ffb73b8e8b39d6bd61bd960e43ed3eb3c582d4a"
  end
  on_intel do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-x64.dmg"
    sha256 "fdf19a70903be787e373d62d85d147bd48430592e938dc50de7eca3be9129d90"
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
