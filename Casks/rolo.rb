cask "rolo" do
  version "0.2.0"
  sha256 "46dbf6a2edc664a1112981957d35324d3d5ac21e7c10f0b373864831dd9abb1e"

  url "https://github.com/grahamotte/Rolo/releases/download/v#{version}/Rolo-macos-#{version}.zip"
  name "Rolo"
  desc "Window switcher for the current desktop, opened with a three-finger swipe or fn"
  homepage "https://github.com/grahamotte/Rolo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Rolo.app"

  zap trash: [
    "~/Library/LaunchAgents/com.grahamotte.rolo.plist",
    "~/Library/Logs/rolo.log",
    "~/Library/Preferences/com.grahamotte.rolo.plist",
  ]
end
