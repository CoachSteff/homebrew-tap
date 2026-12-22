cask "agentshade" do
  version "1.9.0"
  sha256 "7d3c411407db457f6957ff0a37e8ced33dd4d58e1a2ebd02321f540c1feccf90"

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
