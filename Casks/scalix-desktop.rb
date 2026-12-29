cask "scalix-desktop" do
  arch arm: "arm64"

  version "0.8.0"
  sha256 "939736724e8f5f460c04b44fd55adfe4edafb8f08678c069effbaf8c469e28f6"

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
