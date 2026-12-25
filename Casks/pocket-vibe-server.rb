cask "pocket-vibe-server" do
  version "1.0.0,227"
  sha256 "373d27ba82c73270dcd9ca7dcaaf6ad3416432b84f194137b84915418f5ad5c5"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-325-1-mac#{version.csv.second}-arm64.dmg"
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
