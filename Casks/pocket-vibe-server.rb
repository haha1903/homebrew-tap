cask "pocket-vibe-server" do
  version "1.0.0,238"
  sha256 "5d29a43b2ab3920d86c50434e74108dc3f2e31d922c8dcf38117b0c6c2c7ea00"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-333-mac#{version.csv.second}-arm64.dmg"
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
