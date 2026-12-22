cask "dayshade" do
  version "1.11.0"
  sha256 "beda2a85c7c5bbdf87a1f648f9f87104c9bedb9c357d14574862d25fb84461c5"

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
