cask "pocket-vibe-server" do
  version "1.0.0,234"
  sha256 "33f8b38fb0d770bdceff1117a9118546a06fa931f60b478bcf98b9240eb21b7d"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-330-mac#{version.csv.second}-arm64.dmg"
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
