cask "pocket-vibe-server" do
  version "1.0.0,236"
  sha256 "dee895d4a7c4f42cfadbe4947f6e60a983e10ade6a144ae4254259c40fb8cd9c"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-331-1-mac#{version.csv.second}-arm64.dmg"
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
