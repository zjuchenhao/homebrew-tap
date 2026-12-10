cask "winc" do
  version "0.2.991"

  on_arm do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-arm64.dmg"
    sha256 "f766b967e6c5bb4262a84dd4ed74887eb718e1f67a3bd861513e09d42f7bc403"
  end
  on_intel do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-x64.dmg"
    sha256 "f2aeafd01650cb323cd7607d303932af5c73bb510144a49bb3b0eb67120e639f"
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
