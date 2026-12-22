cask "agentshade" do
  version "1.8.0"
  sha256 "31b41ec739f5be6f1369ccb21b8de4d777417f87f71f776e97e7f67469cf9a25"

  url "https://github.com/CoachSteff/agentshade/releases/download/v#{version}/Agentshade-#{version}.dmg"
  name "Agentshade"
  desc "Idle screen that shows your AI agents at work"
  homepage "https://agentshade.coachsteff.live/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Agentshade.app"

  zap trash: "~/Library/Preferences/io.github.coachsteff.agentshade.plist"
end
