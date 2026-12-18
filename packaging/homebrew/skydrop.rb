# Homebrew cask template, filled at release: the Release workflow sets `version`
# and `sha256` (the SHA-256 of Skydrop-macOS.dmg as listed in SHA256SUMS) and
# attaches the filled skydrop.rb to the release. The zero placeholder below
# never matches a real download, so an unfilled cask fails closed.
cask "skydrop" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/AnvithAnvi/SkyDrop/releases/download/v#{version}/Skydrop-macOS.dmg",
      verified: "github.com/AnvithAnvi/SkyDrop/"
  name "Skydrop"
  desc "Open-source voice and screen agent that clicks and types in your apps"
  homepage "https://skydrop.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Skydrop.app"

  zap trash: [
    "~/.config/skydrop",
    "~/.skydrop",
    "~/Library/Application Support/Skydrop",
    "~/Library/Logs/Skydrop",
    "~/Library/Preferences/com.anvith.skydrop.app.plist",
  ]

  caveats <<~EOS
    Skydrop is not notarized yet. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
