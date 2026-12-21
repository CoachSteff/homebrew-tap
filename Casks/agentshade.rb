cask "agentshade" do
  version "1.6.0"
  sha256 "4934697100c680b7ce7d77754ec9e81a5c3afab1004bb4571c9010a8db819580"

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
