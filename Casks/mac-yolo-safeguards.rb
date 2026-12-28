cask "mac-yolo-safeguards" do
  version "1.2.14"
  sha256 "fcb0fd5153539ac5d1cf86ddcf3b96210c273b1943dac2f0a99128f1ee7208e3"

  url "https://github.com/IgorGanapolsky/mac-yolo-safeguards-releases/releases/download/v#{version}/MacYoloSafeguards-#{version}.dmg"
  name "Mac YOLO"
  desc "Menu bar & Dock app with Quiet Sentinel that shows and cleans up what AI coding agents leave running"
  homepage "https://macyolosafeguards.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mac YOLO.app"
end
