cask "dayshade" do
  version "1.11.1"
  sha256 "bf42dce73bfa5f875e6ff61069d7dfbcbb119c23f253b24b9136fd119f4efb06"

  url "https://github.com/CoachSteff/dayshade/releases/download/v#{version}/Dayshade-#{version}.dmg"
  name "Dayshade"
  desc "Calm, branded desktop for every screen you share"
  homepage "https://github.com/CoachSteff/dayshade"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Dayshade.app"

  uninstall quit: "io.github.coachsteff.dayshade"

  zap trash: [
    "~/Library/Application Support/Dayshade",
    "~/Library/Preferences/io.github.coachsteff.dayshade.plist",
    "~/Library/Saved Application State/io.github.coachsteff.dayshade.savedState",
  ]
end
