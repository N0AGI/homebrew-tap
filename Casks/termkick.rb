cask "termkick" do
  version "11142026.06.09.1"
  sha256 "f2b3f90d6e0e3c6cca120880e0dfcd8a816b43a0544f1f486f99e2c10d0f02aa"

  url "https://products.n0agi.com/termkick/termkick-#{version}.zip"
  name "termkick"
  desc "SSH client and local terminal with tabs, split panes and snippets"
  homepage "https://products.n0agi.com/termkick/"

  depends_on macos: :tahoe

  app "termkick.app"

  # termkick's own data only. Never ~/.ssh: termkick_config and termkick-backups
  # live there and belong to the user's SSH setup.
  zap trash: [
    "~/Library/Application Support/termkick",
    "~/Library/Preferences/com.n0agi.termkick.plist",
    "~/Library/Saved Application State/com.n0agi.termkick.savedState",
  ]
end
