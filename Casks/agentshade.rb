cask "agentshade" do
  version "1.7.0"
  sha256 "7f4966988db38208e0b0674bd801701792aaf613352ca54fc0a4391629af8d40"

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
