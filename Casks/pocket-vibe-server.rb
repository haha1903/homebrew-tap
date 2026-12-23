cask "pocket-vibe-server" do
  version "1.0.0,222"
  sha256 "ecd5b6761e8a440a8b63e053771eb5945c1db43f574ef62710a8ceeea0c82605"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-320-mac#{version.csv.second}-arm64.dmg"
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
