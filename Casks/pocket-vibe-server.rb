cask "pocket-vibe-server" do
  version "1.0.0,235"
  sha256 "f3c087a08d83028e997bff7e503f5c1d043d427d0a93caf579e10529d11ae528"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-331-mac#{version.csv.second}-arm64.dmg"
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
