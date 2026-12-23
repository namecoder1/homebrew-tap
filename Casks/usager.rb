cask "usager" do
  version "0.1.1"
  sha256 "0afcd42a8103b60b7fed13b80903598915f5d67e1536d462a3c2de5c94180da4"

  url "https://github.com/namecoder1/usager-releases/releases/download/v#{version}/Usager.zip"
  name "Usager"
  desc "Menu bar tracker for Claude usage limits"
  homepage "https://usager.pages.dev/"

  auto_updates true
  depends_on macos: :tahoe

  app "Usager.app"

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
