cask "pocket-vibe-server" do
  version "1.0.0,214"
  sha256 "324bb18bf805b49ec87a7ccf7bab16f46a91c07dcefe432e4e1c8d7754c0a2a2"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-309-mac#{version.csv.second}-arm64.dmg"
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
