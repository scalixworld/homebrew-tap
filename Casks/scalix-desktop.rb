cask "scalix-desktop" do
  arch arm: "arm64"

  version "0.6.0"
  sha256 "290ad2ad03197663dae6129dbac5d99b15cf5b7ff78f650852c62b6bdd3a0caf"

  url "https://scalix.world/downloads/desktop/Scalix-#{version}-#{arch}.dmg"
  name "Scalix"
  desc "Multi-model AI desktop workspace with browser automation and Scalix Crew"
  homepage "https://scalix.world/desktop"

  livecheck do
    url "https://scalix.world/downloads/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Scalix.app"

  zap trash: [
    "~/Library/Application Support/Scalix",
    "~/Library/Caches/world.scalix.desktop",
    "~/Library/Preferences/world.scalix.desktop.plist",
    "~/Library/Saved Application State/world.scalix.desktop.savedState",
  ]
end
