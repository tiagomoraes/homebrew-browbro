cask "browbro" do
  version "0.1.8"
  sha256 "c0664060099a1f1ee05210780ee173456df178c45f49ce9c519a8ce2cc6ee691"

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
