cask "gklets" do
  version "1.0.1"
  sha256 "eebc129e17140883ea7892ccffcec5256c34c86f83a13971bc59c6b059cc07b5"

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
