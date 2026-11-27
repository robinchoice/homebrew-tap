cask "savor" do
  arch arm: "arm64", intel: "x64"

  version "0.6.53"
  sha256 arm:   "93d62fe8d398cac5c0a63c0572d98d90c32c76c28c89497fc5cd66c5bc4ff2f7",
         intel: "718e9864e1324d1fba5545ea91c133029bfd3b250178244c91d972f12fde9aa3"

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
