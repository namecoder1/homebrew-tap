cask "usager" do
  version "1.0"
  sha256 "5b5c05202c56166db635a037252376d318781e9810881bb58f68ee783cffefe3"

  url "https://github.com/namecoder1/usager-releases/releases/download/v#{version}/Usager.zip"
  name "Usager"
  desc "Menu bar tracker for Claude usage limits"
  homepage "https://usager.pages.dev/"

  auto_updates true
  depends_on macos: :tahoe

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
