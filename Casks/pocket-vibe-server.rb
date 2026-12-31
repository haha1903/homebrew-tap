cask "pocket-vibe-server" do
  version "1.0.0,237"
  sha256 "251368cc93dc774f2a26fa4d79496b18bbb74a0f184aca90a9a0d096da79de5f"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-332-mac#{version.csv.second}-arm64.dmg"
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
