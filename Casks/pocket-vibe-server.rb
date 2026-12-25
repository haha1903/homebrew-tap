cask "pocket-vibe-server" do
  version "1.0.0,231"
  sha256 "06e89cb780e0b5b2085248fcfd4ddd544dc84c75c10201b0cc904fb03134f93f"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-327-mac#{version.csv.second}-arm64.dmg"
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
