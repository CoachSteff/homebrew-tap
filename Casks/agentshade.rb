cask "agentshade" do
  version "1.9.1"
  sha256 "981dbe5255f7b2c206466ae824751160e96a624fb933d869898e433dc546ac12"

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
