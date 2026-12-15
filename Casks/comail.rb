cask "comail" do
  version "0.2.68"
  sha256 "4814c38a0bc56ae1a1e6d71a2b45ad49af0c2e153056614d130b1b119ec498d9"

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
