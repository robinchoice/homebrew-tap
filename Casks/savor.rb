cask "savor" do
  arch arm: "arm64", intel: "x64"

  version "0.6.55"
  sha256 arm:   "d38ae427f45ff8634348ab0b4506bcbe21671f47b9fd7712f66078030aa15028",
         intel: "6bdaa79b20c92bd37b43a848f41458a43a4ea36ccef765bd42c1ce3e95489186"

  url "https://github.com/robinchoice/savor/releases/download/v#{version}/Savor-#{version}-#{arch}.dmg",
      verified: "github.com/robinchoice/savor/"
  name "Savor"
  desc "Workspace for coding agents that report back"
  homepage "https://savor.pleasance.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Savor.app"

  # ~/.savor stays: it holds the projects list, paired devices and the worktrees of unmerged work.
  zap trash: [
    "~/Library/Application Support/Savor",
    "~/Library/Caches/savor-desktop-updater",
    "~/Library/Preferences/dev.savor.app.plist",
    "~/Library/Saved Application State/dev.savor.app.savedState",
  ]
end
