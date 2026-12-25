cask "pocket-vibe-server" do
  version "1.0.0,229"
  sha256 "f2bfbbffbb01a76e1a1c84f8fee7fc84b8868e522a2619bc782f811215d4c67d"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-326-mac#{version.csv.second}-arm64.dmg"
  name "Pocket Vibe Server"
  desc "Host Codex and Claude Code chats for paired Pocket Vibe devices"
  homepage "https://remote.changhai.me/mac/"

  livecheck do
    url "https://remote.changhai.me/updates/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version.split.first},#{item.version}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pocket Vibe Server.app"
end
