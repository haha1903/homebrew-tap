cask "pocket-vibe-server" do
  version "1.0.0,221"
  sha256 "d58d9427126910b6d49a08e950c414cf17d7e11d17e62ca0893f9211e124e736"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-319-mac#{version.csv.second}-arm64.dmg"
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
