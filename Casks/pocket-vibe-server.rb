cask "pocket-vibe-server" do
  version "1.0.0,239"
  sha256 "ff116423ee1127be525dd9f7ba3978f4e57bc5572e7fdcc4c9e5cdcc13099972"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-333-3-mac#{version.csv.second}-arm64.dmg"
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
