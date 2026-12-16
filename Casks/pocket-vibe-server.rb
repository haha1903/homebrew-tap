cask "pocket-vibe-server" do
  version "1.0.0,216"
  sha256 "0af90de219427d61b5125d0c482be734d6207e73a3b0dbdc3de8776670f07e60"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-310-1-mac#{version.csv.second}-arm64.dmg"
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
