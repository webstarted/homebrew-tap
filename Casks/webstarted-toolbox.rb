cask "webstarted-toolbox" do
  version "0.332.0"
  sha256 "36b4dbb15241c51417e82e3ecbe65cd7173699c3b6deb61c1002e650fca5060d"

  url "https://github.com/webstarted/webstarted-toolbox-builds/releases/download/v#{version}/WebstartedToolbox-macos.dmg",
      verified: "github.com/webstarted/webstarted-toolbox-builds/"
  name "Webstarted Toolbox"
  desc "Menu bar hub with widgets for tasks, notes, timers and clipboard history"
  homepage "https://tools.webstarted.com/toolbox/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Webstarted Toolbox.app"

  uninstall quit: "com.webstarted.toolbox"

  zap trash: [
    "~/Library/Application Support/com.webstarted.toolbox",
    "~/Library/Caches/com.webstarted.toolbox",
    "~/Library/LaunchAgents/Webstarted Toolbox.plist",
    "~/Library/Logs/com.webstarted.toolbox",
    "~/Library/Preferences/com.webstarted.toolbox.plist",
    "~/Library/WebKit/com.webstarted.toolbox",
  ]
end
