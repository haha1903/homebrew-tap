cask "pocket-vibe-server" do
  version "1.0.0,224"
  sha256 "1b572f65e966a748a4bf1324c837658a8d2c6a0800c286707cfad6f21ecb2df9"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-323-mac#{version.csv.second}-arm64.dmg"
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
