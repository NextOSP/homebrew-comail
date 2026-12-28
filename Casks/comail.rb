cask "comail" do
  version "0.2.75"
  sha256 "e104294d059c5de1ad72b80dc64b25214032f92752786999b65efe12319a1d69"

  url "https://github.com/DeanOpen/slim-email/releases/download/v#{version}/Slim.Email_#{version}_universal.dmg"
  name "Slim Email"
  name "Comail"
  desc "Keyboard-first desktop email client with a local mailbox"
  homepage "https://github.com/DeanOpen/slim-email"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Slim Email.app"

  zap trash: [
    "~/Library/Application Support/com.deanoss.comail",
    "~/Library/Caches/com.deanoss.comail",
    "~/Library/Logs/com.deanoss.comail",
    "~/Library/Preferences/com.deanoss.comail.plist",
    "~/Library/Saved Application State/com.deanoss.comail.savedState",
    "~/Library/WebKit/com.deanoss.comail",
  ]
end
