cask "scalix-desktop" do
  arch arm: "arm64"

  version "0.8.1"
  sha256 "d53c09c63475d76378221b881952115965e24d91d420a4444ac30a91b503e8b1"

  url "https://scalix.world/downloads/desktop/Scalix-#{version}-#{arch}.dmg"
  name "Scalix"
  desc "Multi-model AI desktop workspace with browser automation and Scalix Crew"
  homepage "https://scalix.world/desktop"

  livecheck do
    url "https://scalix.world/downloads/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Scalix.app"

  zap trash: [
    "~/Library/Application Support/Scalix",
    "~/Library/Caches/world.scalix.desktop",
    "~/Library/Preferences/world.scalix.desktop.plist",
    "~/Library/Saved Application State/world.scalix.desktop.savedState",
  ]
end
