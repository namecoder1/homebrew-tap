cask "usager" do
  version "0.1.0"
  sha256 "e0f6947620ec8d0370c9a89d10a08e41bcba250b4d509636b26f3ac7502f434a"

  url "https://github.com/namecoder1/usager-releases/releases/download/v#{version}/Usager.zip"
  name "Usager"
  desc "Menu bar tracker for Claude usage limits"
  homepage "https://usager.pages.dev/"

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
