cask "pocket-vibe-server" do
  version "1.0.0,218"
  sha256 "b4d80431ed5e4a41fbb82334ad7bd3491c805e61294a18d76630ba9fbad7a7b2"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-315-mac#{version.csv.second}-arm64.dmg"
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
