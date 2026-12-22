cask "dayshade" do
  version "1.10.0"
  sha256 "e2dcf61dc9212f851f121ce4c828190c96ae07ce35480a08be1064be88921f22"

  url "https://github.com/CoachSteff/dayshade/releases/download/v#{version}/Dayshade-#{version}.dmg"
  name "Dayshade"
  desc "Menu bar app that tints the desktop with the colours of the day"
  homepage "https://github.com/CoachSteff/dayshade"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Dayshade.app"

  zap trash: [
    "~/Library/Application Support/Dayshade",
    "~/Library/Preferences/io.github.coachsteff.dayshade.plist",
    "~/Library/Saved Application State/io.github.coachsteff.dayshade.savedState",
  ]
end
