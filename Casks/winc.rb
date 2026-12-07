cask "winc" do
  version "0.2.719"

  on_arm do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-arm64.dmg"
    sha256 "237a05e845544959c77f7b3dd19afbade527aa74186baa1f79dcadb4f86a34bb"
  end
  on_intel do
    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-x64.dmg"
    sha256 "b064aab985fa06fc930feabb56b6b4acf54d8523c020948b4c98da9a164c9db8"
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
