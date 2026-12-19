cask "freya-player" do
  version "1.25.0"
  sha256 "478eb6663425fa52dfec5ed7403955b20cd39aba293226887f968fd4e84a6385"

  url "https://github.com/grahamotte/FreyaPlayer/releases/download/v#{version}/Freya-Player-macos-#{version}.zip"
  name "Freya Player"
  desc "Video player for personal Plex and Jellyfin libraries"
  homepage "https://github.com/grahamotte/FreyaPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Freya Player.app"

  zap trash: [
    "~/Library/Application Scripts/com.grahamotte.freyaplayer",
    "~/Library/Containers/com.grahamotte.freyaplayer",
  ]
end
