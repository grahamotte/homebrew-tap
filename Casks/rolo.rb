cask "rolo" do
  version "0.1.0"
  sha256 "08f02c238c173dbed278093d6bcba9acbe9b131b8a11b3de62002b283a37e1e2"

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
