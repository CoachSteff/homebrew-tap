cask "agentshade" do
  version "1.5.1"
  sha256 "f2238ef9940c3393e2634c07680cf6d60ad00f6a1f917537f60afb8361e8704d"

  url "https://github.com/CoachSteff/agentshade/releases/download/v#{version}/Agentshade-#{version}.dmg"
  name "Agentshade"
  desc "Screen shade that shows which AI agents are working while you are away"
  homepage "https://agentshade.coachsteff.live/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Agentshade.app"

  zap trash: "~/Library/Preferences/io.github.coachsteff.agentshade.plist"
end
