cask "lichen" do
  version "0.6.0"
  sha256 "932947b54edc409917e0a5fb4e106c2d0806bd7f22bd646f49b8a5a1e65d1150"

  url "https://github.com/namecoder1/lichen/releases/download/v#{version}/Lichen-#{version}.zip"
  name "Lichen"
  desc "Animated wallpaper that grows a landscape around desktop icons"
  homepage "https://github.com/namecoder1/lichen"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Lichen.app"

  zap trash: "~/Library/Preferences/io.github.namecoder1.lichen.plist"
end
