cask "conduit-desktop" do
  version "1.0.0"

  url "https://github.com/advenimus/conduit-desktop/releases/download/v#{version}/Conduit-#{version}-arm64.dmg"
  sha256 "ec5f78678b3cac8777f5da5d58263405a48fdb5d309e480e41be93f293afc73d"

  name "Conduit"
  desc "Remote connection manager for SSH, RDP, VNC and web sessions with MCP support"
  homepage "https://conduitdesktop.com/"

  livecheck do
    url "https://github.com/advenimus/conduit-desktop/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Conduit.app"

  uninstall quit: "com.conduit.app"

  zap trash: [
    "~/Library/Application Support/conduit",
    "~/Library/Caches/com.conduit.app",
    "~/Library/HTTPStorages/com.conduit.app",
    "~/Library/Logs/Conduit",
    "~/Library/Preferences/com.conduit.app.plist",
    "~/Library/Saved Application State/com.conduit.app.savedState",
  ]
end
