cask "lichen" do
  version "0.5.0"
  sha256 "529cc8d3f904ab9a65afd827170476f045e355d1d844c072f1a1e06041755b33"

  url "https://github.com/namecoder1/lichen/releases/download/v#{version}/Lichen-#{version}.zip"
  name "Lichen"
  desc "Sfondo animato che fa crescere un paesaggio attorno alle icone del desktop"
  homepage "https://github.com/namecoder1/lichen"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Lichen.app"

  zap trash: "~/Library/Preferences/io.github.namecoder1.lichen.plist"
end
