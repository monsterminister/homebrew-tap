cask "gklets" do
  version "1.0.2"
  sha256 "479e4b643719b7faacd03fef467c535f90c9c4e91fee2bc88ca2f6b15bbf0962"

  url "https://github.com/monsterminister/gklets/releases/download/v#{version}/Gklets-#{version}.dmg"
  name "Gklets"
  desc "Shows the output of shell commands and pictures on the desktop"
  homepage "https://monsterminister.github.io/gklets/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Gklets.app"

  uninstall launchctl: "at.local.gklets",
            quit:      "io.github.monsterminister.gklets"

  zap trash: [
    "~/.config/gklets",
    "~/Library/LaunchAgents/at.local.gklets.plist",
    "~/Library/Preferences/io.github.monsterminister.gklets.plist",
  ]
end
