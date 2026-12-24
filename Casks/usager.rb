cask "usager" do
  version "1.0.2"
  sha256 "800fd7d30ac37abacd6feed21b30821ee8f9b4cb038e7dde375b4a85552d522d"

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
