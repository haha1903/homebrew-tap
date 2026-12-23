cask "pocket-vibe-server" do
  version "1.0.0,220"
  sha256 "cb90adbfd350b60fb54bddecdaff700a4bb135e10736fff95301928b5468bb8f"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-317-mac#{version.csv.second}-arm64.dmg"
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
