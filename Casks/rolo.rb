cask "rolo" do
  version "0.2.1"
  sha256 "48fb521019bd01823ecbcb9f88ef5c89a3df9b5a5c9beba5f6c74823a164ac19"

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
