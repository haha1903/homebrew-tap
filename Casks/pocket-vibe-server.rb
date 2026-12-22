cask "pocket-vibe-server" do
  version "1.0.0,217"
  sha256 "ab9e08aca825d39f081fd2ac481bf0ff2cd646a0a81fad56a7b24dcd1a689793"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-313-mac#{version.csv.second}-arm64.dmg"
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
