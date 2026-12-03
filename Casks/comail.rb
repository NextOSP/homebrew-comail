cask "comail" do
  version "0.2.51"
  sha256 "d4486d4582faa09e9c609cba62afb507510fc9a2129aacbb75660f17a0f5b13e"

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
