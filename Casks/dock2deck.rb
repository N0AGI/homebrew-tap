cask "dock2deck" do
  # publish.sh sets version + sha256 on each release.
  version "12152026.07.50.1"
  sha256 "36d052ed60d665467da4b5abca2596897235234ff2e1b228710d735b372f4df7"

  url "https://products.n0agi.com/dock2deck/dock2deck-#{version}.zip"
  name "Dock2Deck"
  desc "Menu-bar app that mirrors the macOS Dock onto an Elgato Stream Deck (not affiliated with Elgato)"
  homepage "https://products.n0agi.com/dock2deck/"

  # Universal build (lipo: x86_64 arm64, CLI #72 2026-12-12), so no arch limit.
  depends_on macos: ">= :sonoma"

  app "Dock2Deck.app"

  # Dock2Deck's own files only. Not the Stream Deck profile it filled (the user's deck), and not
  # the Keychain items (trial start, license key, activation), so a reinstall keeps the license.
  zap trash: [
    "~/Library/Application Support/Dock2Deck",
    "~/Library/Preferences/com.n0agi.dock2deck.plist",
  ]
end
