cask "savor" do
  arch arm: "arm64", intel: "x64"

  version "0.6.56"
  sha256 arm:   "a2d14ba1419cb8b16505ac68d38cbc0716613a769c4491ec0515261733c96b14",
         intel: "20bc213a3fcb735098f54ddf05f3ba0fedf5d48cdda0b2e68c1ce08485abb146"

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
