cask "pocket-vibe-server" do
  version "1.0.0,232"
  sha256 "0b440b1696e15da62c6aaa0805fa4c314aa30760db6258fec6957b5c5fbec096"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-328-mac#{version.csv.second}-arm64.dmg"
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
