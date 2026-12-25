cask "pocket-vibe-server" do
  version "1.0.0,228"
  sha256 "5a7a58701b57c19f76da48f3be82e5d7f911ccd741aa1e9f118506d85682c13d"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-325-2-mac#{version.csv.second}-arm64.dmg"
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
