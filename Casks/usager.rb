cask "usager" do
  version "1.2.1"
  sha256 "1ca7b6ff4af8f533f09bca2582f6d68f15f385cc6dab8bd670e436f5ade8ea53"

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
