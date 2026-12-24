cask "usager" do
  version "1.1"
  sha256 "b493c582218cb16f26cbaaaa8c87966178ed90ca6bd272febb6f874b4ef5365b"

  url "https://github.com/namecoder1/usager-releases/releases/download/v#{version}/Usager.zip"
  name "Usager"
  desc "Menu bar tracker for Claude usage limits"
  homepage "https://usager.pages.dev/"

  auto_updates true
  depends_on macos: :sequoia

  app "Usager.app"
  binary "#{appdir}/Usager.app/Contents/Resources/usager.sh", target: "usager"

  uninstall launchctl: "app.usager.wake",
            quit:      "app.usager.mac",
            delete:    [
              "/Library/Application Support/Usager",
              "/Library/LaunchDaemons/app.usager.wake.plist",
            ]

  zap trash: [
    "~/Library/Application Support/Usager",
    "~/Library/Preferences/app.usager.mac.plist",
  ]
end
