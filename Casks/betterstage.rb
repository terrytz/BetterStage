cask "betterstage" do
  version "2.4.0"
  sha256 "fa90fbfb3d537e5af4ae1d81f716fb40776fe0b3a51d1a3d82e351347068a375"

  url "https://update.betterstage.app/BetterStage-#{version}.dmg"
  name "BetterStage"
  desc "Workspace manager with stages, tiling, tabs, and window snapping"
  homepage "https://betterstage.app/"

  livecheck do
    url "https://update.betterstage.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  # Before Homebrew 5.1.11, :sonoma meant macOS 14 only.
  legacy_homebrew = Version.new(HOMEBREW_VERSION) < "5.1.11"
  depends_on macos: legacy_homebrew ? ">= :sonoma" : :sonoma

  app "BetterStage.app"

  zap trash: [
    "~/Library/Application Support/app.betterstage.macos",
    "~/Library/Application Support/BetterStage",
    "~/Library/Caches/app.betterstage.macos",
    "~/Library/Preferences/app.betterstage.macos.plist",
  ]
end
