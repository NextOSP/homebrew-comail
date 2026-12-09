cask "comail" do
  version "0.2.57"
  sha256 "437427e66a9116ba81a20a01a691b019e1dcfe32bde2588afb51f9c3c890bdf1"

  url "https://github.com/NextOSP/comail/releases/download/v#{version}/Comail_#{version}_universal.dmg"
  name "Comail"
  desc "Keyboard-first desktop email client with a local mailbox"
  homepage "https://github.com/NextOSP/comail"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Comail.app"

  zap trash: [
    "~/Library/Application Support/com.deanoss.comail",
    "~/Library/Caches/com.deanoss.comail",
    "~/Library/Logs/com.deanoss.comail",
    "~/Library/Preferences/com.deanoss.comail.plist",
    "~/Library/Saved Application State/com.deanoss.comail.savedState",
    "~/Library/WebKit/com.deanoss.comail",
  ]
end
