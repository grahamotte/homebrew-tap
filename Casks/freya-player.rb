cask "freya-player" do
  version "1.26.0"
  sha256 "2df7fc67122f782ccce246fff7a87ee1b1ffd8350089e415e5d8de30144f9ec1"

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
