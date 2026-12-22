cask "lichen" do
  version "0.7.0"
  sha256 "47b7e9eb9ba9d307b0d9b30aaba066672778e1a7e631cfad8fce99ee9d209085"

  url "https://github.com/namecoder1/lichen/releases/download/v#{version}/Lichen-#{version}.zip"
  name "Lichen"
  desc "Animated wallpaper that grows a landscape around desktop icons"
  homepage "https://github.com/namecoder1/lichen"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Lichen.app"

  zap trash: "~/Library/Preferences/io.github.namecoder1.lichen.plist"
end
