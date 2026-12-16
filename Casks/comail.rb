cask "comail" do
  version "0.2.69"
  sha256 "d81cd224232f89b56ca1289d75716fd307070c857cd84494e5aa90884b158aeb"

  url "https://github.com/NextOSP/comail/releases/download/v#{version}/Slim.Email_#{version}_universal.dmg"
  name "Slim Email"
  name "Comail"
  desc "Keyboard-first desktop email client with a local mailbox"
  homepage "https://github.com/NextOSP/comail"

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
