cask "pocket-vibe-server" do
  version "1.0.0,223"
  sha256 "97d77fc8886498b88e24c40728daf2bd7bce516e3cf90b36ebb8031247b15efe"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-322-mac#{version.csv.second}-arm64.dmg"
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
