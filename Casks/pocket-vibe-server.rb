cask "pocket-vibe-server" do
  version "1.0.0,226"
  sha256 "e340bbb26828810d40c94daee400100516444f99dac105381f94b009c0b834f7"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-325-mac#{version.csv.second}-arm64.dmg"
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
