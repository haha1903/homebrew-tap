cask "pocket-vibe-server" do
  version "1.0.0,240"
  sha256 "d1e40227334b581369f91efbd67ac8ba435b1aa9dcaf33b384f617a5831e81c0"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-334-mac#{version.csv.second}-arm64.dmg"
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
