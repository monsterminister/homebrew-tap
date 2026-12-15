cask "gklets" do
  version "1.0"
  sha256 "68c49f03e1a061ac279bd14c8f60a3993a54b5c20bc19101c44ef9fffdb86ad8"

  url "https://github.com/monsterminister/gklets/releases/download/v#{version}/Gklets-#{version}.dmg"
  name "Gklets"
  desc "Shows the output of shell commands and pictures on the desktop"
  homepage "https://monsterminister.github.io/gklets/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Gklets.app"

  uninstall launchctl: "at.local.gklets",
            quit:      "io.github.monsterminister.gklets"

  zap trash: [
    "~/.config/gklets",
    "~/Library/LaunchAgents/at.local.gklets.plist",
    "~/Library/Preferences/io.github.monsterminister.gklets.plist",
  ]
end
