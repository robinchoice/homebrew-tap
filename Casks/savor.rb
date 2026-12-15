cask "savor" do
  arch arm: "arm64", intel: "x64"

  version "0.6.54"
  sha256 arm:   "2fdd225c29383d671be4287332bf9a31f1f0b9c56d961d2f59b0c09e411ca599",
         intel: "f8219feea3cafc3a84cb887c0d49fffe4f215f6196a89b7621a04562e3a180c0"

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
