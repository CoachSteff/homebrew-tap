cask "dayshade" do
  version "1.7.0"
  sha256 "85cfe358ed443c4f0c7e48ffdaffeaf4d959df6ee13804b2e04693dd9a27efec"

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
