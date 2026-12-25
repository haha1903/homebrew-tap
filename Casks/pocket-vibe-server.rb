cask "pocket-vibe-server" do
  version "1.0.0,225"
  sha256 "761c920ac3f39b25ab2717d18c93bb30d153af76d69ae549871a7296830bc416"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-324-mac#{version.csv.second}-arm64.dmg"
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
