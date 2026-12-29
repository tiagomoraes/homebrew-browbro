cask "browbro" do
  version "0.1.9"
  sha256 "55bf30b6539bb760427d6d89cf17cd4db177d69ccfc61eee3392ec7421f7b224"

  url "https://github.com/tiagomoraes/browbro/releases/download/v#{version}/BrowBro.dmg",
      verified: "github.com/tiagomoraes/browbro/"
  name "BrowBro"
  desc "Menu-bar browser router for picking a browser or Chrome profile per link"
  homepage "https://browbro.tiagomoraes.cloud/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on macos: :sonoma

  app "BrowBro.app"

  zap trash: [
    "~/Library/Application Support/BrowBro",
    "~/Library/Preferences/cloud.tiagomoraes.browbro.plist",
    "~/Library/Preferences/so.aca.browbro.plist",
  ]
end
