cask "winc" do
  version "0.2.441"

  on_arm do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-arm64.dmg"
    sha256 "8b52bcf02887c7d96a75841d54755038eec89dd25ca0fc000ca2a25de9f39b1a"
  end
  on_intel do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-x64.dmg"
    sha256 "4881e53fd49a861ca6a514bf103c0acbf57a8f9152f1deae9b6a9373490a4bd9"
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
