cask "agentshade" do
  version "1.6.1"
  sha256 "09eafe6b422a70e1f471397725b814dcbc24ca766ea362bfa6c490f19a06e270"

  url "https://github.com/CoachSteff/agentshade/releases/download/v#{version}/Agentshade-#{version}.dmg"
  name "Agentshade"
  desc "Screen shade that shows which AI agents are working while you are away"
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
