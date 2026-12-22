cask "dayshade" do
  version "1.10.1"
  sha256 "9fe9c202bcd44cc28af928f8120fc9dccd43c2cd5afce6fc5a2fa31f59df2fc0"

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
