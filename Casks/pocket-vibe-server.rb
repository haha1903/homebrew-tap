cask "pocket-vibe-server" do
  version "1.0.0,215"
  sha256 "f119d4277b76c3dae6ca19154f2bf2ef8162d5a733b931002c09961d9e3da645"

  url "https://remote.changhai.me/downloads/Pocket-Vibe-#{version.csv.first}-310-mac#{version.csv.second}-arm64.dmg"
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
