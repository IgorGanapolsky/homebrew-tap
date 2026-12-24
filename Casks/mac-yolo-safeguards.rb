cask "mac-yolo-safeguards" do
  version "1.2.13"
  sha256 "2a3ef2f573e982e404e9ec18ab9d3caec29014079f783bec59ea1a15419d9d25"

  url "https://github.com/IgorGanapolsky/mac-yolo-safeguards-releases/releases/download/v#{version}/MacYoloSafeguards-#{version}.dmg"
  name "Mac YOLO Safeguards"
  desc "Menu bar app that shows and cleans up what AI coding agents leave running"
  homepage "https://macyolosafeguards.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacYoloSafeguards.app"
end

