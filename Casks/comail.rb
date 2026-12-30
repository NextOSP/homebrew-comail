cask "comail" do
  version "0.2.79"
  sha256 "3784c10de28335a46fd1dbba35df4c2e90e5a2ba6531c605121e3aa25d3a19cf"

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
