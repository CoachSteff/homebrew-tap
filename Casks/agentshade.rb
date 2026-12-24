cask "agentshade" do
  version "1.9.3"
  sha256 "3069b2ff3c020d995a1e339fddd793cabf5847b0c5993bad640313d444966aa6"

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
