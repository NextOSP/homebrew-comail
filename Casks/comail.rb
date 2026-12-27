cask "comail" do
  version "0.2.71"
  sha256 "4ad8d2a532a97311ea65c07b9798c897e9644b9636c58446665d2fe1d10d105e"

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
