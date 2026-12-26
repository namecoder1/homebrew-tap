cask "usager" do
  version "1.2"
  sha256 "efb6e7a93b263e3a3646cd30946ad3a426a439156fcf2f87a5b4d33a18bce5e0"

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
