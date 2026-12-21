cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 :no_check

  url "https://build.stencil.so/d/tern/latest/macos-#{arch}"
  name "Tern"
  desc "Native terminal with persistent sessions and workspace blocks"
  homepage "https://stencil.so/tern"

  livecheck do
    url "https://build.stencil.so/api/products/tern/latest/macos-#{arch}"
    strategy :json do |json|
      json.dig("build", "version")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tern.app"
  binary "#{appdir}/Tern.app/Contents/MacOS/tern", target: "tern"

  uninstall quit: [
    "so.stencil.tern",
    "so.stencil.tern.tray",
  ]

  zap trash: [
    "~/.config/tern",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/so.stencil.tern.sfl*",
    "~/Library/Application Support/so.stencil.tern",
    "~/Library/Application Support/Tern",
    "~/Library/Caches/so.stencil.tern",
    "~/Library/Caches/Tern",
    "~/Library/HTTPStorages/so.stencil.tern",
    "~/Library/LaunchAgents/so.stencil.tern.remote-login.plist",
    "~/Library/LaunchAgents/so.stencil.tern.remote.plist",
    "~/Library/Logs/Tern",
    "~/Library/Logs/tern-remote.log",
    "~/Library/Preferences/so.stencil.tern.plist",
    "~/Library/Saved Application State/so.stencil.tern.savedState",
    "~/Library/WebKit/so.stencil.tern",
  ]
end
